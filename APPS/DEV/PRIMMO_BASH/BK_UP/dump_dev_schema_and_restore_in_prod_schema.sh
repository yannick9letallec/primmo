#! /bin/bash 

dev_schema=primmo_bash_dev
prod_schema=primmo_bash_prod

# 1 - dump schema dev
pg_dump -U yannick -d primmo_bash -n primmo_bash_dev -c --if-exists --inserts --rows-per-insert=100 -f dev_bkup.sql


# 2 - rename schema
sed "s/${dev_schema}/${prod_schema}/g" ./dev_bkup.sql > ./prod_restore.sql


# 3 - load bk_up in prod
psql -U yannick -d primmo_bash -c "drop schema ${prod_schema} cascade;"
psql -U yannick -d primmo_bash -c "create schema ${prod_schema};"
psql -U yannick -d primmo_bash < ./prod_restore.sql
psql -U yannick -d primmo_bash < ./prod_restore.sql
