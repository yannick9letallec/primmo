BEGIN;

set LOCAL search_path to primmo,document,public;
SET LOCAL client_min_messages = warning;

SELECT public.plan(1);

insert into caution_percues ( montant_percu, fk_location ) values ( 360, 3 );
insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2025-02-26', 40, 3 );

SELECT results_eq(
    $$ ( SELECT EXISTS( SELECT id from paiement_defaut where fk_location = 3 ) ) $$,
    $$ VALUES( false::boolean ) $$,
    '[ OK ] Aucun Paiement defaut crée.'
);

SELECT * FROM finish();

ROLLBACK;