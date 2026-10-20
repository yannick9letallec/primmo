drop table if exists note_domaine cascade;
create table if not exists note_domaine (
	id bigint generated always as identity,
	label text not null unique
);
INSERT INTO note_domaine ( label ) VALUES ( 'bien' ), ( 'actif' ), ( 'personas' ), ( 'location' ), ( 'equipement' ), ( 'entretient' );

DROP FUNCTION IF EXISTS f_ins_note_domaine cascade;
CREATE OR REPLACE FUNCTION f_ins_note_domaine()
RETURNS TRIGGER as $$
 DECLARE
	p_table_name text = concat( 'note_', NEW.label );
	p_constraint_name text = 'fk_' || p_table_name;
	p_pk_name text = 'fk_cible, id_cible';
 BEGIN
 	raise notice '[ FUNCTION ] : f_ins_note_domaine';
 	raise notice 'NEW : %', row_to_json( NEW );

	execute format( 'create table if not exists %I partition of note for values in ( %L )', p_table_name, new.label );
	execute format( 'alter table %I add constraint %I foreign key( fk_cible, id_cible ) references note on update cascade on delete cascade', p_table_name, p_constraint_name );

	return new;
END
$$ 
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER;
COMMENT ON FUNCTION f_ins_note_domaine IS 'Pour chaque valeur ds la table note_domaine crée la structure correpondante pour le systeme de partitionnement.';

drop trigger if exists t_ins_note_domaine;
create or replace trigger t_ins_note_domaine 
before insert on note_domaine
FOR EACH ROW EXECUTE FUNCTION f_ins_note_domaine();


drop table note cascade;
create table if not exists note (
	id bigint generated always as identity,
	fk_cible text references note_domaine( label ) on update cascade on delete cascade,
	id_cible bigint not null,
	ts_date_creation date not null default current_date,
	titre text not null,
	contenu text not null,
	primary key( fk_cible, id_cible )
) partition by list( fk_cible );


create table if not exists note_location partition of note for values in ( 'location' );
alter table note_location add constraint fk_note_location foreign key( fk_cible, id_cible ) references note on update cascade on delete cascade;

create table if not exists note_bien partition of note for values in ( 'bien' );
alter table note_bien add constraint fk_note_bien foreign key( fk_cible, id_cible ) references note on update cascade on delete cascade;


PART +
 - quite easy 
 - dynamic ok
 - migration proof ok
 - 
 
 HERITAGE + 
 - spécialisation OK
 - migration proof / dynamic OK
 - 

