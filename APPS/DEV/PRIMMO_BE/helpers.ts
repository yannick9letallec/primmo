// DJWT ( Deno JWT )
import { create, verify, getNumericDate } from "https://deno.land/x/djwt@v3.0.2/mod.ts";
import { datetime, diffInMin, diffInMillisec } from "https://deno.land/x/ptera/mod.ts";

// For filetype extraction ( more secure from buffer ). vs std lib from path ( less secure; prone to spoofing )
import { fileTypeFromBuffer } from "npm:file-type";
// PG
import { Client } from "npm:pg";

const secret = Deno.env.get( "jwt_secret" )

export async function jwt_generate( { login, mdp, session_id, db_name } ){
	console.log( 'FUNCTION jwt_generate' )

	let iat = getNumericDate( 0 ),
		nb_min = 0.5,
		exp = iat + getNumericDate( 60 * nb_min ) // for testing ( 5 mn jwt validity )

	const key = await crypto.subtle.importKey(
		"raw",
		new TextEncoder().encode(secret),
		{ name: "HMAC", hash: "SHA-256" },
		false,
		["sign", "verify"],
	);

	const jwt = await create(
	  { alg: "HS256", typ: "JWT" },
	  {
	    iss: "menage_app",
	    sub: "primmo_menage_user",
	    exp, // 1/2 hour
	    iat,
	    login,
	    mdp,
	    db_name,
	    session_id
	  },
	  key,
	);

	console.log( "key : ", key )
	console.log( "jwt : ", jwt )

	return { key, jwt }
}


export async function jwt_verify( jwt ){
	console.log( 'FUNCTION jwt_verify' )

	const key = await crypto.subtle.importKey(
		"raw",
		new TextEncoder().encode(secret),
		{ name: "HMAC", hash: "SHA-256" },
		false,
		["sign", "verify"],
	);
	const payload = await verify(jwt, key); 

	return payload
}

export function jwt_is_expired( { iat, exp } ){
	console.log( 'FUNCTION jwt_is_expired' )

	console.log( 'iat / exp : ', iat, exp, ( exp - iat ) / 1000 / 60 / 60 )
	// console.log( 'datetime diffinmin : ', diffInMin( datetime( iat ), datetime( exp  ) ) ) 

	// JWT invalid :
	if ( getNumericDate( 0 ) - exp > 0 ){
		console.log( "[ KO ] : JWT Expired" )

		return true
	// JWT valid :
	} else {
		console.log( "[ OK ] : JWT Active" )

		return false
	}
}

export async function jwtAuth_menage ( ctx: Context, next: Next ){
	console.log( 'FUNCTION jwtAuth_menage' )

	console.log( "For each request verify JWT validity ( exept login_submit path which inject the JWT cookie )" ) 
	console.dir( ctx.request.url.pathname ) 

	let payload 

	if( ! ctx.request.url.pathname.includes( 'login_submit' ) ){
		console.log( 'REQUEST IS NOT > login_submit'  )

		let { eta, base_data } = ctx.state

		let jwt  = ( await ctx.cookies.get( 'auth_token' ) )
		console.log( "JWT : ", jwt )

		if ( !jwt ){
			return ctx.response.body = eta.render( "menage_login.eta", base_data )
		}

		// decrypt cookie
		payload =  await jwt_verify( jwt ) 
		console.log( 'payload : ', payload )

		if ( jwt_is_expired( payload ) ){
			console.log( 'JWT IS EXPIRED' )
				    
			let pg_hub = ctx.state.pg_hub,
			{ session_id } = payload,
			sql = {
				text: 'select menage_is_session_valid( $1 )',
				values: [ session_id ] 
			},
			res = await pg_hub.query( sql )

			console.log(  res.rows[ 0 ].menage_is_session_valid, session_id  )

			if( res.rows[ 0 ].menage_is_session_valid ) {
				console.log( ' [ OK ] JWT SESSION > JWT & COOKIE RENEW. ' )
				console.dir( payload )
				const { key, jwt }  = await jwt_generate( payload ) 

				ctx.response.headers.set(
					"Set-Cookie",
					`auth_token=${jwt}; HttpOnly; Secure; SameSite=Strict; Path=/`
				)

			} else {
				console.log( ' [ KO ] JWT SESSION > JWT & COOKIE DROP > FORCE RELOGIN' )

				await ctx.cookies.delete("auth_token");
				await remove_pg_privileges( ctx, payload.login )
				return ctx.response.body = eta.render( "menage_login.eta", base_data )
			}
		} else {
			console.log( 'JWT IS EXPIRED' )
			payload =  await jwt_verify( jwt ) 
			console.log( '/*/*/*/*/*/*/ payload : ', payload )
		}
	}


	ctx.state.jwt_payload = payload
	await next()
}


export async function defineMenageUser ( ctx: Context, next: Next ){
	console.log( 'FUNCTION defineMenageUser' )

	if( ! ctx.request.url.pathname.includes( 'login_submit' ) ){
		const { db_name: database, login: user, mdp: password } = ctx.state.jwt_payload

		const pg_menage = new Client ( {
		  host: "127.0.0.1",
		  port: 5432,
		  database,
		  user,
		  password,
		} );

		ctx.state.pg_menage = pg_menage
		await pg_menage.connect();

	}
	await next()
}

async function remove_pg_privileges( ctx, login ){
	console.log( 'FUNCTION remove_pg_privileges' )

	let pg_hub = ctx.state.pg_hub

	let sql = { text: 'call menage_detacher_privileges( $1 )',
		values: [ login ]
	}

	try {
		let res = await pg_hub.query( sql )
		console.log( '[ OK ] : privilèges supprimés pour le user : ', login )
	} catch( e ) {
		console.log( '[ERROR] : ' + e )
	}
}

export async function executeSQL( sql, sql_client ){
	console.log( 'FUNCTION executeSQL' )

	let res 

	try {
		res = await sql_client.query( sql )
	} catch( e ) {
		console.log( '[ ERROR ] : ' + e )
	}

	return res.rows
}

export async function ecrire_fichiers_sur_disque( files, dest_path ){
	console.log( 'FUNCTION ecrire_fichiers_sur_disque' )

	let document_str = []

	for( let i in files ){
		console.log( 'DEBUG' )
		console.dir( files[ i ] )
		const f = files[ i ],
			file_name = f.name.replaceAll( ' ', '_' ), 
			bytes = new Uint8Array(await f.arrayBuffer() )

		console.info( file_name )
		document_str.push( dest_path + file_name )
		await Deno.writeFile( dest_path + file_name, bytes);
	}

	return document_str
}

export async function getMenageBesoins( pg_menage, user ){
	console.log( 'FUNCTION getMenageBesoins' )

	const sql = { text: `select * from menage.menage_besoin where fk_ferme_par is null`, }
	const res = await executeSQL( sql, pg_menage )
	return res
}

export async function getFileType( doc ){
	console.log( 'FUNCTION getFileType' )
	console.dir( doc )

	const buf = await Deno.readFile( doc ),
		type = await fileTypeFromBuffer( buf )

	console.dir( type )
	return type

}
