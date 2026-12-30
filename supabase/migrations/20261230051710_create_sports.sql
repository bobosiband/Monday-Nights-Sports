
-- list of sports
create table public.sports (
    id uuid primary key default gen_random_uuid(),
    name text not null unique
);

insert into public.sports (name) values
('Soccer'),
('Basketball'),
('Baseball'),
('Tennis'),
('Golf'),
('Swimming'),
('Running'),
('Cycling'),
('Volleyball'),
('Rugby'),
('Touch Football');

alter table public.sports enable row level security;

create policy "Anyone can read sports" 
    on public.sports for select 
    using (true);
    