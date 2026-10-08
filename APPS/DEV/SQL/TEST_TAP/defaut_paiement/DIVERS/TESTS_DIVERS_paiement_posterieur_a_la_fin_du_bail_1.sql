\echo 'Paiement postérieur à la fin du bail - tous loyers à jour.';
BEGIN;

set LOCAL search_path to primmo,document,public;
SET LOCAL client_min_messages = warning;

SELECT public.plan(1);

insert into caution_percues ( montant_percu, fk_location ) values ( 360, 3 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2025-04-20', 1940, 3 );

SELECT throws_ok (
    $$ insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2025-08-20', 1, 3 ) $$
);

SELECT * FROM finish();

ROLLBACK;