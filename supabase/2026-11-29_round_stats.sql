-- Up & down and sand save numbers per round (for the Statistik tab)
alter table public.rounds
  add column if not exists updown_tries smallint check (updown_tries between 0 and 18),
  add column if not exists updown_made  smallint check (updown_made  between 0 and 18),
  add column if not exists sand_tries   smallint check (sand_tries   between 0 and 18),
  add column if not exists sand_made    smallint check (sand_made    between 0 and 18);
alter table public.rounds drop constraint if exists rounds_updown_ok;
alter table public.rounds add constraint rounds_updown_ok check (coalesce(updown_made,0) <= coalesce(updown_tries,0) and coalesce(sand_made,0) <= coalesce(sand_tries,0));
