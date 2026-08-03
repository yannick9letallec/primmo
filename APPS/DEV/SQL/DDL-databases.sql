
-- specific ICU template from template0. As template1 locale_provider is libc. ( made by initdb )
-- Template DB is not erasable !
-- DROP database IF EXISTS primmo_template_icu ;
create database primmo_template_icu is_template TRUE template template0  owner yannick locale_provider icu icu_locale fr_FR encoding utf8 strategy WAL_LOG; 
\c primmo_template_icu

create extension btree_gist;
create extension dblink;
create extension hstore;
create extension lo;
create extension pgcrypto;
-- https://github.com/Florents-Tselai/pgpdf
create extension pgpdf; 
-- git@github.com:theory/pgtap.git
create extension pgtap;
-- dnf install postgresql-plperl
create extension plperl;
create extension plpgsql;
-- dnf install postgresql-plpython3 
create extension plpython3u;
create extension postgres_fdw;
create extension tablefunc;
-- !! NEEDS TO BE INSTALLED ON POSTGRE DB !!
create extension pgcron;
create extension pg_durable;


-- then from the first template create user specific primmo_dbs
-- WAL_LOG ( slow but concurrential OK )
-- FILE_COPY ( fast but lock the source / template db -- OK when template is not open to cx, which is our case )
DROP database IF EXISTS primmo_yannick;


create database primmo_yannick owner yannick template primmo_template_icu encoding utf8 icu_locale fr_FR is_template false locale_provider icu strategy FILE_COPY;
ALTER database primmo_yannick SET search_path TO primmo,documents;

create schema if not exists primmo;
create schema if not exists document;

REVOKE ALL ON DATABASE primmo_yannick FROM PUBLIC;