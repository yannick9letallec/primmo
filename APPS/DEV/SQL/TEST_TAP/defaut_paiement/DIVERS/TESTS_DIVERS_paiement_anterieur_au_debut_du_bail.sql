\echo 'Paiement antérieur à la fin du bail.';
BEGIN;

set LOCAL search_path to primmo,document,public;
SET LOCAL client_min_messages = warning;

SELECT public.plan(1);

insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );


SELECT throws_ok (
    $$ insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-04-20', 219, 9 ) $$
);

SELECT * FROM finish();

ROLLBACK;