// DJWT ( Deno JWT )
import { create, verify, getNumericDate } from "https://deno.land/x/djwt@v3.0.2/mod.ts";
import { datetime, diffInMin, diffInMillisec } from "https://deno.land/x/ptera/mod.ts";


const secret = Deno.env.get( "jwt_secret" )

export async function jwt_generate( role, pwd, session_id ){
	let iat = + new Date(),
		nb_min = 0.5

	let exp = iat + ( 1000 * 60 * nb_min ) // for testing ( 5 mn jwt validity )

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
	    role,
	    pwd,
	    session_id
	  },
	  key,
	);

	console.log( "key : ", key )
	console.log( "jwt : ", jwt )

	return { key, jwt }
}


export async function jwt_verify( jwt ){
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
	console.log( 'iat / exp : ', iat, exp, ( exp - iat ) / 1000 / 60 / 60 )
	// console.log( 'datetime diffinmin : ', diffInMin( datetime( iat ), datetime( exp  ) ) ) 

	// JWT invalid :
	if ( + new Date() - exp > 0 ){
		console.log( "[ KO ] : JWT Expired" )

		return true
	// JWT valid :
	} else {
		console.log( "[ OK ] : JWT Active" )

		return false
	}
}

export async function jwtAuth_menage ( ctx: Context, next: Next ){
	console.log( "For each request verify JWT validity ( exept login_submit path which inject the JWT cookie )" ) 
	console.dir( ctx.request.url.pathname ) 

	if( ! ctx.request.url.pathname.includes( 'login_submit' ) ){

		let eta = ctx.state.eta
		let base_data = ctx.state.base_data

		let jwt  = ( await ctx.cookies.get( 'auth_token' ) )
		console.log( "JWT : ", jwt )
		console.dir( jwt )

		if ( !jwt ){
			return ctx.response.body = eta.render( "menage_login.eta", base_data )
		}

		// decrypt cookie
		const payload =  await jwt_verify( jwt ) 
		console.log( 'payload : ', payload )

		// extract session key 
		// verify validity 
		
		if ( jwt_is_expired( payload ) ){
			console.log( 'JWT IS EEXPIRED' )
				    
			let pg_hub = ctx.state.pg_hub,
			session_id = payload.session_id,
			sql = {
				text: 'select menage_is_session_valid( $1 )',
				values: [ session_id ] 
			},
			res = await pg_hub.query( sql )

			console.log(  res.rows[ 0 ].menage_is_session_valid, session_id  )

			if( res.rows[ 0 ].menage_is_session_valid ) {
				console.log( ' [ OK ] JWT SESSION > JWT & COOKIE RENEW. ' )
				const { key, jwt }  = await jwt_generate( payload.login, payload.mdp, payload.session_id ) 

				ctx.response.headers.set(
					"Set-Cookie",
					`auth_token=${jwt}; HttpOnly; Secure; SameSite=Strict; Path=/`
				)

			} else {
				console.log( ' [ KO ] JWT SESSION > JWT & COOKIE DROP > FORCE RELOGIN' )

				await ctx.cookies.delete("auth_token");
				await remove_pg_privileges( ctx, payload.role )
				return ctx.response.body = eta.render( "menage_login.eta", base_data )
			}
		}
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
