-- In Supabase ausführen unter: SQL Editor -> New query -> einfügen -> Run

create table if not exists training_plans (
  profile_name text primary key,
  data jsonb not null default '{"exercises": [], "completions": {}}'::jsonb,
  updated_at timestamptz not null default now()
);

-- Row Level Security aktivieren
alter table training_plans enable row level security;

-- Offener Zugriff für alle (kein Login-System in dieser App).
-- ACHTUNG: Das bedeutet, jeder mit dem anon-Key kann jedes Profil lesen
-- und überschreiben, wenn er den Profilnamen kennt/errät.
-- Für eine private/geschützte Nutzung müsste echte Nutzer-Authentifizierung
-- (Supabase Auth) ergänzt und die Policies entsprechend eingeschränkt werden.
create policy "Öffentliches Lesen"
  on training_plans for select
  using (true);

create policy "Öffentliches Schreiben"
  on training_plans for insert
  with check (true);

create policy "Öffentliches Aktualisieren"
  on training_plans for update
  using (true)
  with check (true);
