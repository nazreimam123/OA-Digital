# 🛒 OA Digital E-Commerce Platform

A modern **full-stack e-commerce platform** built with **Flutter** and **Supabase**, featuring a customer mobile application and a responsive web-based admin dashboard that share a single real-time backend.

## ✨ Features

### 📱 Customer Mobile App

* User authentication with Supabase
* Browse products by category
* Product search and filtering
* Shopping cart
* Order history and order tracking
* Real-time data synchronization

### 💻 Admin Web Dashboard

* Administrator login
* Dashboard with sales and order overview
* Product management (Create, Read, Update, Delete)
* Category management
* Order management
* Update order delivery status

---

# 📂 Project Structure

```text
OA-Digital/
│
├── oa_mobile/        # Flutter customer mobile application
├── oa_admin/         # Flutter web admin dashboard
└── supabase/        
```

---

# 🏗️ Architecture

```text
Flutter Mobile App
        │
        │
        ├───────────────┐
        │               │
        ▼               ▼
      Supabase Backend 
        │
        ├── Authentication
        ├── PostgreSQL Database
        ├── Row Level Security (RLS)
        ├── Real-time Database
        ├── Storage
        └── Database Triggers
        ▲
        │
Flutter Web Admin Dashboard
```

Both applications share the same Supabase backend, ensuring real-time synchronization across mobile and web platforms.

---

# 🗄️ Supabase Backend

The backend includes:

* User Authentication
* User Profiles
* Product Categories
* Products
* Shopping Cart
* Orders
* Order Items

### Database Triggers

* Automatically creates a user profile after registration.
* Automatically updates product inventory after successful checkout.

### Row Level Security (RLS)

Implemented for secure data access:

* Users can access only their own:

  * Cart
  * Orders
  * Profile

* Administrators have full CRUD access to manage:

  * Products
  * Categories
  * Orders
  * Customers

---

# 🚀 Technologies Used

* Flutter
* Dart
* Supabase
* Flutter Web
* Responsive UI
* Getx State Management

---

# ⚙️ Prerequisites

Before running the project, ensure you have installed:

* Flutter SDK (3.x or later)
* Dart SDK (3.x or later)
* Chrome (for Flutter Web)

---

# ▶️ Getting Started

## Clone the Repository

```bash
git clone https://github.com/your-username/OA-Digital.git
cd OA-Digital
```

---

## Run the Mobile Application

```bash
cd oa_mobile
flutter pub get
flutter run
```

---

## Run the Admin Dashboard

```bash
cd oa_admin
flutter pub get
flutter run -d chrome
```

---

# 📸 Demo

## Mobile Application

* User Registration & Login
* Product Browsing
* Search & Filter
* Shopping Cart
* Checkout
* Order Tracking

## Admin Dashboard

* Dashboard Analytics
* Product Management
* Category Management
* Order Management
* Delivery Status Updates

---

# 👨‍💻 Developed By

**Nazre Imam**

Flutter Developer
