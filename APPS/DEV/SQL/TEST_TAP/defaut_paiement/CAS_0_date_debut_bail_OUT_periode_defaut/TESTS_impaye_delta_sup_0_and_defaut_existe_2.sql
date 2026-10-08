-- =====================================================
-- CAS 0.1 -> DEFAUT -> DEBUT DU BAIL en periode defaut et delta > 0
-- =====================================================
\echo '	-- CAS 0.1 -> DEFAUT -> DEBUT DU BAIL en periode defaut et delta > 0';
BEGIN;

set LOCAL search_path to primmo,document,public;
SET LOCAL client_min_messages = warning;

SELECT public.plan(2);

insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-26', 219, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-10-26', 100, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-12-26', 1000, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2024-01-20', 6500, 9 );



SELECT is(
    ( SELECT count( * ) from paiement_defaut where fk_location = 9 ),
    2::bigint,
    '[ OK ] Paiement defaut crée.'
);

SELECT results_eq( 
	$$ SELECT montant_cumule_maximal, montant_restant_du, ts_periode_fin, est_cloture FROM paiement_defaut WHERE fk_location = 9 ORDER BY id DESC LIMIT 1 $$,
	$$ VALUES( 6500::NUMERIC, 0::NUMERIC, '2024_01'::domain_periode_loyer, TRUE::boolean ) $$,
	'[ OK ] Dernier defaut paiement conforme'
);

SELECT * FROM finish();

ROLLBACK;