-- Supabase → SQL Editor → New query → bu faylı yapışdırıb Run basın
create table if not exists public.erp_data (
  id         int primary key check (id = 1),
  data       jsonb not null,
  rev        int not null default 1,
  updated_at timestamptz not null default now()
);

alter table public.erp_data enable row level security;

create policy "login olanlar oxuya bilər"  on public.erp_data for select to authenticated using (true);
create policy "login olanlar yarada bilər" on public.erp_data for insert to authenticated with check (true);
create policy "login olanlar yeniləyə bilər" on public.erp_data for update to authenticated using (true) with check (true);
