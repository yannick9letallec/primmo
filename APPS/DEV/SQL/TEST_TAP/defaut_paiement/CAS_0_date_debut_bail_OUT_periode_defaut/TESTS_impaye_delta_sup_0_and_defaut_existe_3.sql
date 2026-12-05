-- =====================================================
-- CAS 0.1 -> DEFAUT -> DEBUT DU BAIL en periode defaut et delta > 0
-- =====================================================
\echo '	-- CAS 0.1 -> DEFAUT -> DEBUT DU BAIL en periode defaut et delta > 0';
BEGIN;

set LOCAL search_path to primmo,document,public;
SET LOCAL client_min_messages = warning;

SELECT public.plan(1);

/*
insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-26', 219, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-06-26', 409, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-07-26', 409, 9 );
*/

SELECT pass( 'WIP / LIP sur les tests PG / pgTAP ... ' );

SELECT * FROM finish();

ROLLBACK;	