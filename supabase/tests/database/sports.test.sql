begin;
select plan(8);

-- The table is set up
select has_table('public', 'sports', 'sports table exists');
select ok(
  (select relrowsecurity from pg_class where oid = 'public.sports'::regclass),
  'security is switched on'
);

-- Soccer is there with the right rules
select ok(
  exists (select 1 from public.sports where name = 'Soccer'),
  'Soccer is in the list'
);
select ok(
  (select periods = 2 and cards_allowed and points_win = 3
          and points_draw = 1 and points_loss = 0
   from public.sports where name = 'Soccer'),
  'Soccer has the right rules'
);

-- Bad values are rejected
select throws_ok(
  $$insert into public.sports (name, periods) values ('Bad', 0)$$,
  '23514', null, 'zero periods is rejected'
);

-- Act as someone who is signed out
set local role anon;

select ok(
  (select count(*) from public.sports) > 0,
  'signed out people can read sports'
);
select throws_ok(
  $$insert into public.sports (name, periods) values ('Hack', 2)$$,
  '42501', null, 'signed out people cannot add sports'
);

delete from public.sports;
reset role;

select ok(
  (select count(*) from public.sports) > 0,
  'signed out people cannot delete sports'
);

select * from finish();
rollback;
