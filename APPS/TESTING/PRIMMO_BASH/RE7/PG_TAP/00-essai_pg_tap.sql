SET search_path TO test;

BEGIN;

SELECT plan( 1 );

SELECT ok( 9 < 10 , 'This is OKKKKKKKE' );

SELECT finish();
ROLLBACK;