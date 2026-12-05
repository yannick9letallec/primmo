\echo 'Paiement complet de la période 1, date rcp en defaut.';
BEGIN;

set LOCAL search_path to primmo,document,public;
SET LOCAL client_min_messages = warning;

SELECT public.plan(1);

insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-20', 219, 9 );



SELECT IS (
    EXISTS( SELECT montant_restant_du, ts_periode_fin, est_cloture from paiement_defaut where fk_location = 9 ),
    false,
    '[ OK ] Aucun Paiement defaut crée.'
);

SELECT * FROM finish();

ROLLBACK;