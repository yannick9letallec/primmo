-- =====================================================
-- CAS 0.1 -> DEFAUT -> DEBUT DU BAIL en periode defaut et delta > 0
-- =====================================================
\echo '	-- CAS 0.1 -> DEFAUT -> DEBUT DU BAIL en periode defaut et delta > 0, et cloture ds la periode de debut du bail';
BEGIN;

set LOCAL search_path to primmo,document,public;
SET LOCAL client_min_messages = warning;

SELECT public.plan(1);

insert into caution_percues ( montant_percu, fk_location ) values ( 360, 3 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2025-02-26', 10, 3 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2025-04-26', 30, 3 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2025-05-20', 380, 3 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2025-06-26', 380, 3 );

SELECT results_eq(
    $$ ( SELECT montant_restant_du, ts_periode_fin, est_cloture from paiement_defaut where fk_location = 3 ) $$,
    $$ VALUES( 760.00::numeric( 10 , 2 ),null::domain_periode_loyer, false::boolean ) $$,
    '[ OK ] Paiement defaut crée.'
);

SELECT * FROM finish();

ROLLBACK;