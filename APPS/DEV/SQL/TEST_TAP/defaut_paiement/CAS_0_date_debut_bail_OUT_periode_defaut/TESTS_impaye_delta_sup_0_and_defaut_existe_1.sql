-- =====================================================
-- CAS 0.1 -> DEFAUT -> DEBUT DU BAIL en periode defaut et delta > 0
-- =====================================================
\echo '	-- CAS 0.1 -> DEFAUT -> DEBUT DU BAIL en periode defaut et delta > 0';
BEGIN;

set LOCAL search_path to primmo,document,public;
SET LOCAL client_min_messages = warning;

SELECT public.plan(1);

insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-26', 219, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-06-26', 400, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-07-26', 400, 9 );

SELECT is(
    ( SELECT count( id ) from paiement_defaut where fk_location = 9 ),
    3::bigint,
    '[ OK ] 3 Paiement defaut crées.'
);

SELECT * FROM finish();

ROLLBACK;	