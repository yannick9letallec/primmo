CREATE OR replace FUNCTION preparer_nouveau_compte ( ulid ) RETURNS text AS '
#!/bin/sh
cat /home/yannick/.profile
' LANGUAGE plsh;