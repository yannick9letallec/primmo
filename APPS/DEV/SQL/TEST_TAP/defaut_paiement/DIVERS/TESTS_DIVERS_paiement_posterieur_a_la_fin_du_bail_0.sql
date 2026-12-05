\echo 'Paiement postérieur à la fin du bail - aucun loyer regle durant le bail. Cloture à posteriori. ( Gain au loto )';
BEGIN;

set LOCAL search_path to primmo,document,public;
SET LOCAL client_min_messages = warning;

SELECT public.plan(1);

insert into caution_percues ( montant_percu, fk_location ) values ( 360, 3 );


SELECT lives_ok (
    $$ insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2025-07-20', 1940, 3 ) $$
);

SELECT * FROM finish();

ROLLBACK;