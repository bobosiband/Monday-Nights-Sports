begin;
create extension if not exists pgtap with schema extensions;
select plan(1);
select has_schema('public', 'public schema exists');
select * from finish();
rollback;
