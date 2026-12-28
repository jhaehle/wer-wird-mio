-- Besserwisser-Edition: eigene Bestenliste und eigener Besucherzähler (einmal ausführen)
-- In Supabase: SQL Editor → New query → alles einfügen → Run

create table public.besserwisser_bestenliste (
  id      bigint generated always as identity primary key,
  name    text        not null check (char_length(name) between 1 and 30),
  gewinn  integer     not null check (gewinn in (0,50,100,200,300,500,1000,2000,4000,8000,16000,32000,64000,250000,500000,1000000)),
  datum   timestamptz not null default now()
);

alter table public.besserwisser_bestenliste enable row level security;

-- Jeder darf lesen und neue Ergebnisse eintragen, aber nichts ändern oder löschen
create policy "besserwisser bestenliste lesen"     on public.besserwisser_bestenliste for select to anon using (true);
create policy "besserwisser bestenliste eintragen" on public.besserwisser_bestenliste for insert to anon with check (true);

grant select, insert on public.besserwisser_bestenliste to anon;

-- Gespeichert wird nur die Art des Ereignisses und der Zeitpunkt. Keine Namen, keine IPs, keine Cookies.

create table public.besserwisser_besuche (
  id     bigint generated always as identity primary key,
  art    text        not null check (art in ('aufruf','besucher','spiel')),
  datum  timestamptz not null default now()
);

alter table public.besserwisser_besuche enable row level security;

-- Die Seite darf nur eintragen (nur die Spalte "art"), aber nichts lesen, ändern oder löschen
revoke all on public.besserwisser_besuche from anon, authenticated;
grant insert (art) on public.besserwisser_besuche to anon;
create policy "besserwisser besuche eintragen" on public.besserwisser_besuche for insert to anon with check (true);

-- Auswertung pro Tag (nur für dich im Dashboard, nicht öffentlich)
create view public.besserwisser_besuche_pro_tag with (security_invoker = true) as
select (datum at time zone 'Europe/Berlin')::date as tag,
       count(*) filter (where art = 'aufruf')   as aufrufe,
       count(*) filter (where art = 'besucher') as besucher,
       count(*) filter (where art = 'spiel')    as spiele
from public.besserwisser_besuche
group by 1
order by 1 desc;

revoke all on public.besserwisser_besuche_pro_tag from anon, authenticated;

-- Gibt nur die Gesamtzahl zurück, die einzelnen Einträge bleiben unsichtbar.

create or replace function public.besserwisser_besucher_gesamt()
returns bigint
language sql
stable
security definer
set search_path = public
as $$ select count(*) from public.besserwisser_besuche where art = 'besucher' $$;

revoke all on function public.besserwisser_besucher_gesamt() from public;
grant execute on function public.besserwisser_besucher_gesamt() to anon;
