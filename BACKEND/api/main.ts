import { Application, Router, Context } from "https://deno.land/x/oak/mod.ts";
import { Client } from "https://deno.land/x/postgres/mod.ts";

const router = new Router()
router.get( '/', ( context ) => {
	console.log( ' START --------------' )
	console.log( context )
	console.log( ' END --------------' )

	context.response.body = "BIM"

})

router.post( '/createAccount', ( context ) => {
	console.log( 'CREER COMPTE' )

	context.request.body.json()
		.then( val =>  console.log( val ) )
		.catch( err => console.log( err ) )

	// console.log( context.request.body( {type: "form-data" } ).value )
	context.response.body = "FIN - Creer compte"
})

router.post( '/validateAccount', ( context ) => {
	console.log( 'VALIDER COMPTE' )

	context.request.body.json()
		.then( val =>  console.log( val ) )
		.catch( err => console.log( err ) )

	// console.log( context.request.body( {type: "form-data" } ).value )
	context.response.body = "FIN - valider compte"
})

const client = new Client({
	user: "primmo_unlogged_user",
	database: "primmo_generic_db",
	hostname: "127.0.0.1",
	port: 5432,
	password: "^X$P4BImz3JZV$#%2yau",
})

await client.connect()

{
	const result = await client.queryArray( "select * from utilisateur join compte on fk_compte = id_compte" );
	console.log( result.rows )
}

await client.end()

const kv = await Deno.openKv();

const app = new Application();



/*
// Logger
app.use(async (ctx, next) => {
  ctx.response.body = "----- > "
  const rt = ctx.response.headers.get("X-Response-Time");
  console.log( ":: " + `${ctx.request.method} ${ctx.request.url} - ${rt}`);
  await next();
});

app.use(async (ctx, next) => {
  const start = Date.now();
  const ms = Date.now() - start;
  ctx.response.headers.set("X-Response-Time", `${ms}ms`);
  await next();
});

app.use(( ctx ) => {
	console.log( kv )
	ctx.response.body += "Hello wolrd PRIMMO. These are your first steps !"
})
*/
app.use( router.routes() )
app.use( router.allowedMethods() )

await app.listen( { port: 7000 } )
