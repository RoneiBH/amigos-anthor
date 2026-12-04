begin;
alter table public.anthor_votes drop constraint if exists anthor_votes_place_check;
alter table public.anthor_votes add constraint anthor_votes_place_check check (place between 0 and 10);
commit;
