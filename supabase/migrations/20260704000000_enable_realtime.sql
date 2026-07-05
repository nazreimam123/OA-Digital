-- 20260704000000_enable_realtime.sql
-- Enable Realtime for all required tables

-- Check if supabase_realtime publication exists
do $$
begin
  if not exists (select 1 from pg_publication where pubname = 'supabase_realtime') then
    create publication supabase_realtime;
  end if;
end $$;

-- Alter publication to add tables if they are not already part of it
do $$
begin
  -- products
  if not exists (
    select 1 from pg_publication_rel pr 
    join pg_class c on pr.prrelid = c.oid 
    join pg_publication p on pr.prpubid = p.oid 
    where p.pubname = 'supabase_realtime' and c.relname = 'products'
  ) then
    alter publication supabase_realtime add table public.products;
  end if;

  -- categories
  if not exists (
    select 1 from pg_publication_rel pr 
    join pg_class c on pr.prrelid = c.oid 
    join pg_publication p on pr.prpubid = p.oid 
    where p.pubname = 'supabase_realtime' and c.relname = 'categories'
  ) then
    alter publication supabase_realtime add table public.categories;
  end if;

  -- orders
  if not exists (
    select 1 from pg_publication_rel pr 
    join pg_class c on pr.prrelid = c.oid 
    join pg_publication p on pr.prpubid = p.oid 
    where p.pubname = 'supabase_realtime' and c.relname = 'orders'
  ) then
    alter publication supabase_realtime add table public.orders;
  end if;

  -- order_items
  if not exists (
    select 1 from pg_publication_rel pr 
    join pg_class c on pr.prrelid = c.oid 
    join pg_publication p on pr.prpubid = p.oid 
    where p.pubname = 'supabase_realtime' and c.relname = 'order_items'
  ) then
    alter publication supabase_realtime add table public.order_items;
  end if;

  -- cart_items
  if not exists (
    select 1 from pg_publication_rel pr 
    join pg_class c on pr.prrelid = c.oid 
    join pg_publication p on pr.prpubid = p.oid 
    where p.pubname = 'supabase_realtime' and c.relname = 'cart_items'
  ) then
    alter publication supabase_realtime add table public.cart_items;
  end if;

  -- wishlist
  if not exists (
    select 1 from pg_publication_rel pr 
    join pg_class c on pr.prrelid = c.oid 
    join pg_publication p on pr.prpubid = p.oid 
    where p.pubname = 'supabase_realtime' and c.relname = 'wishlist'
  ) then
    alter publication supabase_realtime add table public.wishlist;
  end if;

  -- profiles
  if not exists (
    select 1 from pg_publication_rel pr 
    join pg_class c on pr.prrelid = c.oid 
    join pg_publication p on pr.prpubid = p.oid 
    where p.pubname = 'supabase_realtime' and c.relname = 'profiles'
  ) then
    alter publication supabase_realtime add table public.profiles;
  end if;
end $$;
