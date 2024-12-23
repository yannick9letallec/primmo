/*
export class Equipement {

	async lister( context ){
		console.log( 'Route : Equipement Lister' )

		const list_result = await logged_client.queryObject( "SELECT e.*, c.id_categorie, c.label as label_categorie FROM EQUIPEMENT.EQUIPEMENT e INNER JOIN equipement.categories_equipement c ON e.fk_categorie_equipement = c.id_categorie;" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	}
}
*/
