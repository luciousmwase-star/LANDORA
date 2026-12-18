-- Run in Supabase SQL Editor. Configure RLS and create an admin user in Authentication.
create extension if not exists pgcrypto;
create table if not exists public.properties (
 id uuid primary key default gen_random_uuid(), title text not null, location text not null,
 size text, price_mwk numeric, purpose text default 'Residential', description text,
 status text not null default 'draft' check(status in ('draft','published','sold')),
 created_at timestamptz not null default now()
);
create table if not exists public.buyer_inquiries (
 id uuid primary key default gen_random_uuid(), name text not null, phone text not null,
 location text not null, budget_mwk numeric, purpose text, details text, status text default 'new',
 created_at timestamptz not null default now()
);
create table if not exists public.seller_submissions (
 id uuid primary key default gen_random_uuid(), name text not null, phone text not null,
 location text not null, size text, price_mwk numeric, purpose text, details text, status text default 'new',
 created_at timestamptz not null default now()
);
alter table public.properties enable row level security;
alter table public.buyer_inquiries enable row level security;
alter table public.seller_submissions enable row level security;
-- Public can view only published listings. Admins signed in can manage all properties.
create policy "Public published properties" on public.properties for select using (status='published' or auth.role()='authenticated');
create policy "Admin manage properties" on public.properties for all to authenticated using (true) with check (true);
-- Public forms may submit inquiries; only signed-in admins can read/update/delete them.
create policy "Public submit buyer inquiry" on public.buyer_inquiries for insert to anon, authenticated with check (true);
create policy "Admin read buyer inquiries" on public.buyer_inquiries for select to authenticated using (true);
create policy "Admin update buyer inquiries" on public.buyer_inquiries for update to authenticated using (true) with check (true);
create policy "Public submit seller lead" on public.seller_submissions for insert to anon, authenticated with check (true);
create policy "Admin read seller leads" on public.seller_submissions for select to authenticated using (true);
create policy "Admin update seller leads" on public.seller_submissions for update to authenticated using (true) with check (true);
-- Note: for production, restrict authenticated policies to a dedicated admin role/allowlist,
-- add spam protection and validate land ownership/authorization outside this website.
