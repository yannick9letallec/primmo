import { ulid } from "https://deno.land/x/ulid/mod.ts";
import { SMTPClient } from "https://deno.land/x/denomailer/mod.ts";


let account_ulid = ulid()

const { SENDER_EMAIL, MTA_URL, PWD_EMAIL, RECV_EMAIL } = Deno.env.toObject();

console.log( '\n', SENDER_EMAIL, PWD_EMAIL, RECV_EMAIL, MTA_URL, account_ulid, '\n' )

const client = new SMTPClient({
  connection: {
    debug: {
	    log: true
    },
    client: {
	    log: true
    },
    hostname: MTA_URL,
    port: 465,
    tls: true,
    auth: {
      username: SENDER_EMAIL,
      password: PWD_EMAIL
    },
  },
});
	console.log( "1 KO ---> CREATION DU CLIENT SMTP. " )

	errorHandling()

try {
await client.send({
	  from: SENDER_EMAIL,
	  to: SENDER_EMAIL,
	  subject: "example",
	  mimeType: 'text/html; charset="utf-8"',
	  html: "BONJOUr, <h1> BLAH </h1> --- !lkjd  dfgdfg  dfs g </h1><p> some <i> valuable </i> text for some <em> even </em> <s> more valuable </s> users </p> <b> en gras </b> <a href='http://localhost:4201/validateAccount?token=" + account_ulid + "123/dfg*fd652G45'> link for validation </a>",
});

} catch( e ){
	console.log( "2 KO ---> ENVOI DE L'EMAIL. ", e )

	errorHandling()
}

function errorHandling(){
	console.log( "ERRO CATCHED OK - EVER" )
}

await client.close();
