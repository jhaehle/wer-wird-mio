-- Öffentliche Besucherzahl für die Startseite
-- In Supabase: SQL Editor → New query → alles einfügen → Run
-- Gibt nur die Gesamtzahl zurück, die einzelnen Einträge bleiben unsichtbar.

create or replace function public.besucher_gesamt()
returns bigint
language sql
stable
security definer
set search_path = public
as $$ select count(*) from public.besuche where art = 'besucher' $$;

revoke all on function public.besucher_gesamt() from public;
grant execute on function public.besucher_gesamt() to anon;
