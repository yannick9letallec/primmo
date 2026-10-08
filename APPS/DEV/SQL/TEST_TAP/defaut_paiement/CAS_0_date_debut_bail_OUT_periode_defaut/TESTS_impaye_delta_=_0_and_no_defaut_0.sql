\echo 'Paiement complet de la période 1, date rcp en defaut, paiement fragmenté.';
BEGIN;

set LOCAL search_path to primmo,document,public;
SET LOCAL client_min_messages = warning;

SELECT public.plan(1);

insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-19', 119, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-20', 50, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-22', 50, 9 );


SELECT results_eq(
    $$ ( SELECT EXISTS( SELECT id from paiement_defaut where fk_location = 9 ) ) $$,
    $$ VALUES( false::boolean ) $$,
    '[ OK ] Aucun Paiement defaut crée.'
);

SELECT * FROM finish();

ROLLBACK;