
-- specific ICU template from template0. As template1 locale_provider is libc. ( made by initdb )
DROP database IF EXISTS primmo_template_icu ;
create database primmo_template_icu is_template TRUE template template0  owner yannick locale_provider icu icu_locale fr_FR encoding utf8 strategy WAL_LOG; 
\c primmo_template_icu

create extension btree_gist;
create extension dblink;
create extension hstore;
create extension lo;
create extension pgcrypto;
create extension pgpdf; 
create extension pgtap;
create extension plperl;
create extension plpgsql;
create extension plpython3u;
create extension postgres_fdw;
create extension tablefunc;


-- then from the first template create user specific primmo_dbs
DROP database IF EXISTS primmo_yannick;
create database primmo_yannick owner yannick template primmo_template_icu encoding utf8 icu_locale fr_FR is_template false locale_provider icu strategy WAL_LOG;
ALTER database primmo_yannick SET search_path TO primmo,public;