-- Ranking de Enredo: una fila por jugador y día. Sin cuentas: cada móvil tiene un id aleatorio y un apodo.
create table if not exists public.enredo_results (
  player_id uuid not null,
  nick text not null check (char_length(nick) between 1 and 20),
  day int not null check (day between 0 and 100000),
  misses int not null check (misses between 0 and 4),
  win boolean not null,
  created_at timestamptz not null default now(),
  primary key (player_id, day)
);
alter table public.enredo_results enable row level security;
create policy "todos leen" on public.enredo_results for select to anon using (true);
create policy "cada uno añade su resultado" on public.enredo_results for insert to anon
  with check (created_at > now() - interval '1 minute');
grant select, insert on public.enredo_results to anon;

-- Desde el 16/12/2026: cuentas con apodo y contraseña. Los resultados solo se guardan con la
-- función enredo_submit (requiere sesión) y solo para el día actual. Ver migraciones en Supabase:
-- enredo_results_secs, enredo_only_current_day, enredo_accounts, enredo_today_search_path.
