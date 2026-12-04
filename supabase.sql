create table if not exists public.anthor_votes (
 id bigint generated always as identity primary key,
 name text not null unique check (char_length(name) between 2 and 100),
 place integer not null check (place between 0 and 15),
 date integer not null check (date between 0 and 7),
 hour integer not null check (hour between 0 and 3),
 created_at timestamptz not null default now()
);
alter table public.anthor_votes enable row level security;
revoke all on public.anthor_votes from anon, authenticated;
create or replace function public.anthor_vote(p_name text,p_place integer,p_date integer,p_hour integer)
returns void language plpgsql security definer set search_path = '' as $$
begin
 insert into public.anthor_votes(name,place,date,hour) values (lower(regexp_replace(btrim(p_name),'\s+',' ','g')),p_place,p_date,p_hour);
exception when unique_violation then raise exception 'Este nome já votou.';
end; $$;
create or replace function public.anthor_results()
returns table(place integer,date integer,hour integer,n bigint)
language sql security definer set search_path = '' as $$
 select v.place,v.date,v.hour,count(*) from public.anthor_votes v group by v.place,v.date,v.hour;
$$;
revoke all on function public.anthor_vote(text,integer,integer,integer) from public;
revoke all on function public.anthor_results() from public;
grant execute on function public.anthor_vote(text,integer,integer,integer) to anon, authenticated;
grant execute on function public.anthor_results() to anon, authenticated;
