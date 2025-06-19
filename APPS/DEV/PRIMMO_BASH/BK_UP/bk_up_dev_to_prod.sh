#! /bin/bash 

dev_schema=primmo_bash_dev
prod_schema=primmo_bash_prod

# 1 - dump schema dev
pg_dump -U yannick -d primmo_bash -n primmo_bash_dev -c --if-exists -f bk_up_dev.sql


# 2 - remove schema
sed "s/${dev_schema}/${prod_schema}/g" ./bk_up_dev.sql > ./bk_up_prod.sql


# 3 - load bk_up in prod
psql -U yannick -d primmo_bash < ./bk_up_prod.sql
