#! /bin/bash 

dev_schema=primmo_bash_dev
test_schema=primmo_bash_test

# 1 - dump schema dev
pg_dump -U yannick -d primmo_bash -n primmo_bash_dev -c --if-exists --inserts --rows-per-insert=100 -f dev_bkup.data


# 2 - rename schema
sed "s/${dev_schema}/${test_schema}/g" ./dev_bkup.data > ./test_restore.data


# 3 - load bk_up in test
psql -U yannick -d primmo_bash -c "drop schema ${test_schema} cascade;" -c "create schema ${test_schema};"  
# psql -U yannick -d primmo_bash -c "create schema ${test_schema};"
psql -U yannick -d primmo_bash < ./test_restore.data
psql -U yannick -d primmo_bash < ../SQL/Running_Tests.sql
