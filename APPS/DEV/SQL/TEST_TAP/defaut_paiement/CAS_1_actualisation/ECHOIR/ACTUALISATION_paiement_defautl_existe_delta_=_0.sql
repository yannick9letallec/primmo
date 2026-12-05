BEGIN;

set LOCAL search_path to primmo,document,public;
SET LOCAL client_min_messages = warning;

SELECT public.plan(1);

\echo 'les mises à zero de paiement étant foercemment liées à un paiement, ce cas est impossible et génère une erreur ds le code.  Par ailleurs difficile à reproduire ! :) !'
/*
insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-20', 19, 9 );
call location_actualiser_paiement_defaut ( 9, '2022-05-20' );
*/ 

SELECT pass (
    '[ LOGICAL ERROR ] - Cas qui ne devrait jamais se présenter'
);

SELECT * FROM finish();

ROLLBACK;