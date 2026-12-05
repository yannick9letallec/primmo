#! /bin/bash 

gum confirm "Etes vous sur de vouloir déployer en PROD ! ( Ce script ne devrait plus servir )"

if [[ $? -ne 0 ]]
then
	exit 1
fi

dev_schema=primmo_bash_dev
prod_schema=primmo_bash_prod

# 1 - dump schema dev
pg_dump -U yannick -d primmo_bash -n primmo_bash_dev -c --if-exists --inserts --rows-per-insert=100 -f dev_bkup.data


# 2 - rename schema
sed "s/${dev_schema}/${prod_schema}/g" ./dev_bkup.data > ./prod_restore.data


# 3 - load bk_up in prod
psql -U yannick -d primmo_bash -c "drop schema ${prod_schema} cascade;"
psql -U yannick -d primmo_bash -c "create schema ${prod_schema};"
psql -U yannick -d primmo_bash < ./prod_restore.data
