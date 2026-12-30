-- Sports and the rules each one uses
create table public.sports (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  periods int not null check (periods >= 1),
  period_minutes int check (period_minutes > 0),
  cards_allowed boolean not null default false,
  score_values jsonb not null default '{"point": 1}',
  points_win int not null default 3 check (points_win >= 0),
  points_draw int not null default 1 check (points_draw >= 0),
  points_loss int not null default 0 check (points_loss >= 0)
);

-- Soccer has goals and cards
insert into public.sports (name, periods, cards_allowed, score_values)
values ('Soccer', 2, true, '{"goal": 1}');

-- Basketball has one two and three pointers
insert into public.sports (name, periods, score_values)
values ('Basketball', 2, '{"free_throw": 1, "two": 2, "three": 3}');

-- Every other sport uses the default rules
insert into public.sports (name, periods)
values ('Rugby League', 2), ('Rugby Union', 2), ('Touch Football', 2),
       ('Volleyball', 1), ('Netball', 4), ('Oztag', 2), ('Cricket', 2),
       ('Baseball', 9), ('Softball', 7), ('Tennis', 3), ('Table Tennis', 5),
       ('Badminton', 3), ('Squash', 5), ('Hockey', 2), ('Lacrosse', 4),
       ('American Football', 4), ('Gaelic Football', 2),
       ('Australian Rules Football', 4);

-- Turn on security
alter table public.sports enable row level security;

-- Anyone can read the sports list
create policy "Anyone can read sports"
  on public.sports for select
  using (true);
  