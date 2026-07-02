-- 20260702000000_initial_schema.sql
-- ShopElegant Supabase Database Migration
-- Generates all tables, triggers, search indexes, and Row Level Security (RLS) policies.

-- Enable required extensions
create extension if not exists "uuid-ossp";

-- =========================================================================
-- 1. TABLES DEFINITIONS
-- =========================================================================

-- Profiles Table (holds user metadata linked to Supabase Auth)
create table public.profiles (
    id uuid references auth.users on delete cascade primary key,
    name text not null,
    email text not null unique,
    phone text,
    address text,
    role text not null default 'customer' check (role in ('customer', 'admin', 'super_admin')),
    avatar_url text,
    created_at timestamptz default timezone('utc'::text, now()) not null,
    updated_at timestamptz default timezone('utc'::text, now()) not null
);

-- Categories Table
create table public.categories (
    id text primary key, -- e.g. 'cat_electronics'
    name text not null,
    image_url text,
    created_at timestamptz default timezone('utc'::text, now()) not null
);

-- Products Table
create table public.products (
    id text primary key, -- e.g. 'prod_1'
    category_id text references public.categories(id) on delete set null,
    name text not null,
    description text,
    price numeric(10,2) not null check (price >= 0),
    image_url text,
    stock integer not null default 0 check (stock >= 0),
    rating numeric(3,2) default 5.00 check (rating >= 0.00 and rating <= 5.00),
    status text not null default 'Active' check (status in ('Active', 'Out of Stock', 'Draft')),
    created_at timestamptz default timezone('utc'::text, now()) not null
);

-- Cart Items Table (remote sync for user carts)
create table public.cart_items (
    id uuid default gen_random_uuid() primary key,
    user_id uuid references public.profiles(id) on delete cascade not null,
    product_id text references public.products(id) on delete cascade not null,
    quantity integer not null default 1 check (quantity > 0),
    created_at timestamptz default timezone('utc'::text, now()) not null,
    constraint unique_user_product_cart unique (user_id, product_id)
);

-- Wishlist Table (user favorites)
create table public.wishlist (
    id uuid default gen_random_uuid() primary key,
    user_id uuid references public.profiles(id) on delete cascade not null,
    product_id text references public.products(id) on delete cascade not null,
    created_at timestamptz default timezone('utc'::text, now()) not null,
    constraint unique_user_product_wishlist unique (user_id, product_id)
);

-- Orders Table
create table public.orders (
    id uuid default gen_random_uuid() primary key,
    user_id uuid references public.profiles(id) on delete set null,
    order_number text not null unique,
    delivery_charge numeric(10,2) not null default 0.00 check (delivery_charge >= 0),
    total_amount numeric(10,2) not null check (total_amount >= 0),
    status text not null default 'Pending' check (status in ('Pending', 'Processing', 'OutForDelivery', 'Delivered', 'Cancelled')),
    shipping_address text not null,
    payment_method text not null,
    payment_status text not null default 'Pending' check (payment_status in ('Pending', 'Paid')),
    order_date timestamptz default timezone('utc'::text, now()) not null,
    created_at timestamptz default timezone('utc'::text, now()) not null
);

-- Order Items Table
create table public.order_items (
    id uuid default gen_random_uuid() primary key,
    order_id uuid references public.orders(id) on delete cascade not null,
    product_id text references public.products(id) on delete set null,
    quantity integer not null check (quantity > 0),
    price numeric(10,2) not null check (price >= 0),
    created_at timestamptz default timezone('utc'::text, now()) not null
);

-- =========================================================================
-- 2. INDEXES DEFINITIONS (Optimized for frequent lookups)
-- =========================================================================
create index idx_products_category on public.products(category_id);
create index idx_products_status on public.products(status);
create index idx_cart_items_user on public.cart_items(user_id);
create index idx_wishlist_user on public.wishlist(user_id);
create index idx_orders_user on public.orders(user_id);
create index idx_orders_status on public.orders(status);
create index idx_order_items_order on public.order_items(order_id);

-- =========================================================================
-- 3. AUTOMATED DATABASE TRIGGERS
-- =========================================================================

-- Trigger function: Update updated_at timestamp on record changes
create or replace function public.set_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

create trigger on_profile_updated
  before update on public.profiles
  for each row execute procedure public.set_updated_at();

-- Trigger function: Auto-create profile row on Supabase Auth SignUp
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, name, email, phone, address, role, avatar_url)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'name', 'New User'),
    new.email,
    new.phone,
    new.raw_user_meta_data->>'address',
    coalesce(new.raw_user_meta_data->>'role', 'customer'),
    new.raw_user_meta_data->>'avatar_url'
  );
  return new;
end;
$$ language plpgsql security definer;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- Trigger function: Adjust product stock level upon placing order
create or replace function public.adjust_product_stock_on_order()
returns trigger as $$
begin
  update public.products
  set stock = stock - new.quantity
  where id = new.product_id;
  
  -- If stock reaches 0, update product status to Out of Stock
  update public.products
  set status = 'Out of Stock'
  where id = new.product_id and stock <= 0;
  
  return new;
end;
$$ language plpgsql security definer;

create trigger on_order_item_placed
  after insert on public.order_items
  for each row execute procedure public.adjust_product_stock_on_order();

-- =========================================================================
-- 4. ROW LEVEL SECURITY (RLS) POLICIES
-- =========================================================================

-- Enable RLS
alter table public.profiles enable row level security;
alter table public.categories enable row level security;
alter table public.products enable row level security;
alter table public.cart_items enable row level security;
alter table public.wishlist enable row level security;
alter table public.orders enable row level security;
alter table public.order_items enable row level security;

-- Helper function: Check if current authenticated user is admin
create or replace function public.is_admin()
returns boolean as $$
begin
  return exists (
    select 1 from public.profiles
    where id = auth.uid() and role in ('admin', 'super_admin')
  );
end;
$$ language plpgsql security definer;

-- Profiles policies
create policy "Public read profiles" on public.profiles for select using (true);
create policy "Users modify own profiles" on public.profiles for update using (auth.uid() = id);
create policy "Admins full profiles control" on public.profiles for all using (public.is_admin());

-- Categories policies
create policy "Anyone read categories" on public.categories for select using (true);
create policy "Admins manage categories" on public.categories for all using (public.is_admin());

-- Products policies
create policy "Anyone read active products" on public.products for select using (status != 'Draft' or public.is_admin());
create policy "Admins manage products" on public.products for all using (public.is_admin());

-- Cart items policies
create policy "Users read own cart" on public.cart_items for select using (auth.uid() = user_id);
create policy "Users manage own cart" on public.cart_items for all using (auth.uid() = user_id);

-- Wishlist policies
create policy "Users read own wishlist" on public.wishlist for select using (auth.uid() = user_id);
create policy "Users manage own wishlist" on public.wishlist for all using (auth.uid() = user_id);

-- Orders policies
create policy "Users read own orders" on public.orders for select using (auth.uid() = user_id);
create policy "Users insert own orders" on public.orders for insert with check (auth.uid() = user_id);
create policy "Admins manage orders" on public.orders for all using (public.is_admin());

-- Order items policies
create policy "Users read own order items" on public.order_items for select using (
  exists (select 1 from public.orders where id = order_items.order_id and user_id = auth.uid())
);
create policy "Users insert own order items" on public.order_items for insert with check (
  exists (select 1 from public.orders where id = order_items.order_id and user_id = auth.uid())
);
create policy "Admins manage order items" on public.order_items for all using (public.is_admin());

-- =========================================================================
-- 5. STORAGE BUCKETS CONFIGURATION (METADATA INSERTS)
-- =========================================================================

-- Insert standard public buckets into storage schema
insert into storage.buckets (id, name, public) 
values 
  ('product-images', 'product-images', true),
  ('avatars', 'avatars', true),
  ('banners', 'banners', true)
on conflict (id) do nothing;

-- Storage RLS Policies
create policy "Product images read access" on storage.objects for select using (bucket_id = 'product-images');
create policy "Product images upload access" on storage.objects for insert with check (
  bucket_id = 'product-images' and public.is_admin()
);
create policy "Product images delete access" on storage.objects for delete using (
  bucket_id = 'product-images' and public.is_admin()
);

create policy "Avatars read access" on storage.objects for select using (bucket_id = 'avatars');
create policy "Avatars upload access" on storage.objects for insert with check (
  bucket_id = 'avatars' and auth.uid()::text = (storage.foldername(name))[1]
);
create policy "Avatars delete access" on storage.objects for delete using (
  bucket_id = 'avatars' and auth.uid()::text = (storage.foldername(name))[1]
);

create policy "Banners read access" on storage.objects for select using (bucket_id = 'banners');
create policy "Banners upload access" on storage.objects for insert with check (
  bucket_id = 'banners' and public.is_admin()
);
create policy "Banners delete access" on storage.objects for delete using (
  bucket_id = 'banners' and public.is_admin()
);
