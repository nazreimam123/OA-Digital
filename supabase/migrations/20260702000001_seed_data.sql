-- 20260702000001_seed_data.sql
-- Seed initial categories and products into remote Supabase database.

-- Seed categories
insert into public.categories (id, name, image_url) values
('cat_electronics', 'Electronics', 'https://images.unsplash.com/photo-1519389950473-47ba0277781c?w=400'),
('cat_fashion', 'Fashion', 'https://images.unsplash.com/photo-1483985988355-763728e1935b?w=400'),
('cat_grocery', 'Grocery', 'https://images.unsplash.com/photo-1542838132-92c53300491e?w=400'),
('cat_home', 'Home', 'https://images.unsplash.com/photo-1513694203232-719a280e022f?w=400'),
('cat_beauty', 'Beauty', 'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=400'),
('cat_sports', 'Sports', 'https://images.unsplash.com/photo-1461896836934-ffe607ba8211?w=400')
on conflict (id) do nothing;

-- Seed products
insert into public.products (id, category_id, name, description, price, image_url, stock, rating, status) values
('prod_1', 'cat_electronics', 'Wireless Noise-Cancelling Headphones', 'Immerse yourself in crystal clear sound with Active Noise Cancellation. Features 40 hours battery life.', 199.99, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500', 12, 4.8, 'Active'),
('prod_2', 'cat_electronics', 'Super AMOLED Smart Watch', 'Track your health, sleep, and workouts with ease. Beautiful water-resistant screen and notifications.', 149.99, 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500', 25, 4.5, 'Active'),
('prod_3', 'cat_electronics', 'Mechanical Gaming Keyboard', 'Tactile blue switches provide ultimate typing feedback. Programmable dynamic RGB backlighting.', 89.99, 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=500', 8, 4.7, 'Active'),
('prod_4', 'cat_electronics', 'Ergonomic Wireless Mouse', 'Contoured design supports your wrist for all-day office comfort. Precise optical tracker.', 45.00, 'https://images.unsplash.com/photo-1615663245857-ac93bb7c39e7?w=500', 40, 4.4, 'Active'),
('prod_5', 'cat_fashion', 'Classic Leather Jacket', 'Crafted from 100% premium lambskin leather. Timeless asymmetric zipper styling.', 120.00, 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=500', 10, 4.6, 'Active')
on conflict (id) do nothing;
