begin;
select plan(3);

select has_table('public', 'sports', 'sports table exists');

select ok(
  exists (select 1 from public.sports where name = 'Soccer'),
  'Soccer is in the list'
);

select ok(
  (select relrowsecurity from pg_class where oid = 'public.sports'::regclass),
  'security is switched on'
);

select * from finish();
rollback;
