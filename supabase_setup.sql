-- Ewige Bestenliste für "Wer wird Millionär?"
-- In Supabase: SQL Editor → New query → alles einfügen → Run

create table public.bestenliste (
  id      bigint generated always as identity primary key,
  name    text        not null check (char_length(name) between 1 and 30),
  gewinn  integer     not null check (gewinn in (0,50,100,200,300,500,1000,2000,4000,8000,16000,32000,64000,250000,500000,1000000)),
  datum   timestamptz not null default now()
);

alter table public.bestenliste enable row level security;

-- Jeder darf lesen und neue Ergebnisse eintragen, aber nichts ändern oder löschen
create policy "bestenliste lesen"     on public.bestenliste for select to anon using (true);
create policy "bestenliste eintragen" on public.bestenliste for insert to anon with check (true);

grant select, insert on public.bestenliste to anon;
