BEGIN;

set LOCAL search_path to primmo,document,public;
SET LOCAL client_min_messages = warning;

SELECT public.plan(1);

UPDATE location SET paiement_terme = 'ECHU' WHERE id = 9;

insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-28', 219, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-06-20', 400, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-07-20', 400, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-08-20', 400, 9 );
call location_actualiser_paiement_defaut ( 9, '2022-10-28' );

SELECT results_eq (
    $$ SELECT montant_cumule_maximal, montant_restant_du, ts_periode_debut FROM paiement_defaut WHERE fk_location = 9 ORDER BY id DESC LIMIT 1 $$,
    $$ VALUES( 13213.00::NUMERIC, 13213.00::NUMERIC, '2022_09'::domain_periode_loyer ) $$,
    '[ OK ] DEFAUT EXISTANT. LOYERS HONORE PUIS ABSENCE DE PAIEMENT ...'
);

SELECT * FROM finish();

ROLLBACK;