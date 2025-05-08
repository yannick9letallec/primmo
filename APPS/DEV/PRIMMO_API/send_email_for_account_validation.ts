import { ulid } from "https://deno.land/x/ulid/mod.ts";
import { SMTPClient } from "https://deno.land/x/denomailer/mod.ts";

const { SENDER_EMAIL, MTA_URL, PWD_EMAIL, RECV_EMAIL } = Deno.env.toObject()

console.log( '\n', SENDER_EMAIL, PWD_EMAIL, RECV_EMAIL, MTA_URL, '\n' )

function initierClientSMTP(){
	return new SMTPClient({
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
	})

}

async function envoyerMail( client: any, subject: string, email_UUID ){
	await client.send({
		from: SENDER_EMAIL,
		to: SENDER_EMAIL,
		subject,
		mimeType: 'text/html; charset="utf-8"',
		html: "BONJOUr, <h1> BLAH </h1> --- !lkjd  dfgdfg  dfs g </h1><p> some <i> valuable </i> text for some <em> even </em> <s> more valuable </s> users </p> <b> en gras </b> <a href='http://localhost:4201/validerEmailCompte/" + email_UUID + "'> link for validation </a>",
	});

}

export async function envoyerEmailValidationCreationCompte( email, email_UUID ){
	console.log( "F: Demande Creation Compte" )

	try {
		var client = initierClientSMTP()
	} catch( e ){
		console.log( "1 KO ---> CREATION DU CLIENT SMTP. ", e )

		errorHandling()
	}

	try {
		await envoyerMail( client, "Primmo - Validation de votre email.", email_UUID )
		await client.close();
	} catch( e ){
		console.log( "2 KO ---> ENVOI DE L'EMAIL. ", e )

		errorHandling()
	}
}

function errorHandling(){
	console.log( "ERRO CATCHED OK - EVER" )
}

