BEGIN;

set LOCAL search_path to primmo,document,public;
SET LOCAL client_min_messages = warning;

SELECT public.plan(1);

insert into caution_percues ( montant_percu, fk_location ) values ( 385, 9 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2022-05-26', 219, 9 );

-- is attends un :want sous forme scalaire ( sql tag non requis ! )
SELECT results_eq (
    $$ ( SELECT montant_restant_du, ts_periode_fin, est_cloture from paiement_defaut where fk_location = 9 ) $$,
    $$ VALUES( 0::NUMERIC, '2022_05'::domain_periode_loyer, true::boolean ) $$,
    '[ OK ] Paiement defaut crée et cloturé.'
);

SELECT * FROM finish();

ROLLBACK;