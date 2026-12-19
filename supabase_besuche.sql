-- Besucherzähler für "Wer wird Millionär?"
-- In Supabase: SQL Editor → New query → alles einfügen → Run
-- Gespeichert wird nur die Art des Ereignisses und der Zeitpunkt. Keine Namen, keine IPs, keine Cookies.

create table public.besuche (
  id     bigint generated always as identity primary key,
  art    text        not null check (art in ('aufruf','besucher','spiel')),
  datum  timestamptz not null default now()
);

alter table public.besuche enable row level security;

-- Die Seite darf nur eintragen (nur die Spalte "art"), aber nichts lesen, ändern oder löschen
revoke all on public.besuche from anon, authenticated;
grant insert (art) on public.besuche to anon;
create policy "besuche eintragen" on public.besuche for insert to anon with check (true);

-- Auswertung pro Tag (nur für dich im Dashboard, nicht öffentlich)
create view public.besuche_pro_tag with (security_invoker = true) as
select (datum at time zone 'Europe/Berlin')::date as tag,
       count(*) filter (where art = 'aufruf')   as aufrufe,
       count(*) filter (where art = 'besucher') as besucher,
       count(*) filter (where art = 'spiel')    as spiele
from public.besuche
group by 1
order by 1 desc;

revoke all on public.besuche_pro_tag from anon, authenticated;
