BEGIN;

set LOCAL search_path to primmo,document,public;
SET LOCAL client_min_messages = warning;

SELECT public.plan(1);

insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-28', 119, 9 );
call location_actualiser_paiement_defaut ( 9, '2026-10-06' );

SELECT results_eq (
    $$ SELECT montant_cumule_maximal, montant_restant_du FROM paiement_defaut WHERE fk_location = 9 $$,
    $$ VALUES( 14513.00::NUMERIC, 14513.00::NUMERIC ) $$,
    '[ OK ] DEFAUT PAIEMENT MAJ POST BAIL'
);

SELECT * FROM finish();

ROLLBACK;