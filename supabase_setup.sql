-- Execute no SQL Editor do Supabase
create table if not exists public.appointments (
 id uuid primary key default gen_random_uuid(),
 customer_name text not null,
 phone text not null,
 address text not null,
 service text not null,
 notes text default '',
 status text not null default 'Pendente' check(status in ('Pendente','Confirmado','Concluído','Cancelado')),
 created_at timestamptz not null default now()
);
alter table public.appointments drop column if exists requested_date;
alter table public.appointments drop column if exists requested_time;
alter table public.appointments add column if not exists address text;
alter table public.appointments add column if not exists service text;
alter table public.appointments add column if not exists notes text default '';
alter table public.appointments add column if not exists status text not null default 'Pendente';
alter table public.appointments add column if not exists created_at timestamptz not null default now();
alter table public.appointments enable row level security;
drop policy if exists "Public can submit appointment requests" on public.appointments;
create policy "Public can submit appointment requests" on public.appointments for insert to anon,authenticated
with check(customer_name is not null and phone is not null and address is not null and service is not null);
drop policy if exists "Admin can read appointments" on public.appointments;
create policy "Admin can read appointments" on public.appointments for select to authenticated
using((auth.jwt()->>'email')='nlucashenrique@gmail.com');
drop policy if exists "Admin can update appointments" on public.appointments;
create policy "Admin can update appointments" on public.appointments for update to authenticated
using((auth.jwt()->>'email')='nlucashenrique@gmail.com') with check((auth.jwt()->>'email')='nlucashenrique@gmail.com');
drop policy if exists "Admin can delete appointments" on public.appointments;
create policy "Admin can delete appointments" on public.appointments for delete to authenticated
using((auth.jwt()->>'email')='nlucashenrique@gmail.com');
grant insert on public.appointments to anon,authenticated;
grant select,update,delete on public.appointments to authenticated;
