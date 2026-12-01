-- Moneta cloud sync payload. Run this in Supabase SQL Editor.
create table if not exists public.moneta_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.moneta_data enable row level security;

create policy "Users access their own Moneta sync data"
on public.moneta_data for all
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- Enable realtime updates for cross-device changes (ignore if already published).
do $$ begin
  alter publication supabase_realtime add table public.moneta_data;
exception when duplicate_object then null;
end $$;
