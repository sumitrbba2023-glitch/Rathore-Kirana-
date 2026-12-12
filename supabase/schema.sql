-- Supabase starter schema. Review security policies before production.
create extension if not exists pgcrypto;

create table if not exists public.shops (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  phone text,
  address text,
  delivery_fee numeric(10,2) not null default 0,
  min_order numeric(10,2) not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  shop_id uuid not null references public.shops(id) on delete cascade,
  name text not null,
  sku text,
  category text,
  unit text not null default 'pcs',
  cost_price numeric(10,2) not null default 0,
  selling_price numeric(10,2) not null default 0,
  stock numeric(12,3) not null default 0,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  shop_id uuid not null references public.shops(id) on delete cascade,
  customer_name text not null,
  customer_phone text not null,
  delivery_address text not null,
  status text not null default 'New'
    check (status in ('New','Accepted','Packing','Out for delivery','Delivered','Cancelled')),
  payment_method text not null default 'Cash on Delivery',
  subtotal numeric(10,2) not null default 0,
  delivery_fee numeric(10,2) not null default 0,
  total numeric(10,2) not null default 0,
  source text not null default 'Online',
  created_at timestamptz not null default now()
);

create table if not exists public.order_items (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.orders(id) on delete cascade,
  product_id uuid references public.products(id),
  product_name text not null,
  quantity numeric(12,3) not null check (quantity > 0),
  unit_price numeric(10,2) not null,
  line_total numeric(10,2) not null
);

create table if not exists public.sales (
  id uuid primary key default gen_random_uuid(),
  shop_id uuid not null references public.shops(id) on delete cascade,
  bill_number text not null,
  payment_method text not null,
  subtotal numeric(10,2) not null,
  tax_total numeric(10,2) not null default 0,
  total numeric(10,2) not null,
  cash_received numeric(10,2) not null default 0,
  change_due numeric(10,2) not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists public.sale_items (
  id uuid primary key default gen_random_uuid(),
  sale_id uuid not null references public.sales(id) on delete cascade,
  product_id uuid references public.products(id),
  product_name text not null,
  quantity numeric(12,3) not null,
  unit_price numeric(10,2) not null,
  cost_price numeric(10,2) not null default 0,
  line_total numeric(10,2) not null
);

create index if not exists products_shop_idx on public.products(shop_id);
create index if not exists orders_shop_created_idx on public.orders(shop_id, created_at desc);
create index if not exists orders_status_idx on public.orders(status);
create index if not exists sales_shop_created_idx on public.sales(shop_id, created_at desc);

-- RLS is intentionally not enabled here because secure owner/staff membership
-- tables and policies must be added before exposing the project publicly.
-- Never expose a service_role key in a browser app.
