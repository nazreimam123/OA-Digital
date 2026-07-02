# ShopElegant E-Commerce Platform

ShopElegant is a full-stack e-commerce solution consisting of a Flutter Mobile Client application for customers and a Flutter Web Admin Dashboard for store operators, both backed by a shared, real-time Supabase cloud database.

---

## 1. Directory Structure

*   [oa_mobile/](file:///D:/Project/OA%20Digital/oa_mobile/): The customer-facing Flutter mobile client.
*   [oa_admin/](file:///D:/Project/OA%20Digital/oa_admin/): The store manager Flutter Web dashboard.
*   [supabase/](file:///D:/Project/OA%20Digital/supabase/): Database migrations and schemas config.

---

## 2. Shared Supabase Backend

Both applications connect to a single Supabase backend containing:
*   **Database Tables:** User profiles, catalog categories/products, cart, wishlist, orders, and order items.
*   **Triggers:** Real-time user profile creation on auth signUp, and automatic inventory stock deduction on purchase checkout.
*   **Row Level Security (RLS):** Isolated user carts, order histories, and wishlists to their respective owners (`auth.uid() = user_id`) while granting full CRUD rights to admins.

---

## 3. Getting Started

### Prerequisites
*   Flutter SDK (3.x or higher)
*   Dart SDK (3.x or higher)
*   Supabase CLI (for database migrations)

### Local Run Commands

*   **Mobile App:**
    ```bash
    cd oa_mobile
    flutter pub get
    flutter run
    ```
*   **Web Admin:**
    ```bash
    cd oa_admin
    flutter pub get
    flutter run -d chrome
    ```
