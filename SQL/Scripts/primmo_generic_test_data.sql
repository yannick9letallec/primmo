INSERT INTO compte ( id_compte, label, fk_type_compte, fk_statut_compte ) VALUES (
	'01HWZSYZF8JE6V7WQRN6R0QWZ7',
	'COMPTE TEST',
	6,
	2
);

INSERT INTO utilisateur( id_utilisateur, login, password, email, nom, prenom, est_verifie, est_createur, fk_compte, fk_role_compte ) VALUES (
	'01HWZSYZGP699KFGTV6Z8MQK2K',
	'a@gmail.com',
	'azerty',
	'a@gmail.com',
	'Un Nom',
	'Un Prénom',
	TRUE,
	TRUE,
	'01HWZSYZF8JE6V7WQRN6R0QWZ7',
	1
);

INSERT INTO validation_email ( email, uuid, is_valid ) VALUES (
	'a@mail.com',
	'6e35c960-b21f-4fbe-b4d8-2f30b89523c9',
	true
);

I
01hwzsyzf8je6v7wqrn6r0qwz7