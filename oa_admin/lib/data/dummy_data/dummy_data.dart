import '../models/category_model.dart';
import '../models/product_model.dart';
import '../models/order_model.dart';
import '../models/order_item_model.dart';
import '../models/customer_model.dart';

final List<CategoryModel> dummyCategories = [
  CategoryModel(id: 'cat_electronics', name: 'Electronics'),
  CategoryModel(id: 'cat_fashion', name: 'Fashion'),
  CategoryModel(id: 'cat_grocery', name: 'Grocery'),
  CategoryModel(id: 'cat_home', name: 'Home'),
  CategoryModel(id: 'cat_beauty', name: 'Beauty'),
  CategoryModel(id: 'cat_sports', name: 'Sports'),
];

final List<ProductModel> dummyProducts = [
  ProductModel(
    id: 'prod_1',
    categoryId: 'cat_electronics',
    name: 'Wireless Noise-Cancelling Headphones',
    description: 'Immerse yourself in crystal clear sound with Active Noise Cancellation.',
    price: 199.99,
    imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=150',
    stock: 12,
    status: 'Active',
    rating: 4.8,
  ),
  ProductModel(
    id: 'prod_2',
    categoryId: 'cat_electronics',
    name: 'Super AMOLED Smart Watch',
    description: 'Track your health, sleep, and workouts with gorgeous touch screens.',
    price: 149.99,
    imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=150',
    stock: 25,
    status: 'Active',
    rating: 4.5,
  ),
  ProductModel(
    id: 'prod_3',
    categoryId: 'cat_electronics',
    name: 'Mechanical Gaming Keyboard',
    description: 'Tactile blue switches provide ultimate typing feedback.',
    price: 89.99,
    imageUrl: 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=150',
    stock: 2, // Low stock
    status: 'Active',
    rating: 4.7,
  ),
  ProductModel(
    id: 'prod_4',
    categoryId: 'cat_electronics',
    name: 'Ergonomic Wireless Mouse',
    description: 'Contoured design supports your wrist for all-day office comfort.',
    price: 45.00,
    imageUrl: 'https://images.unsplash.com/photo-1615663245857-ac93bb7c39e7?w=150',
    stock: 0, // Out of stock
    status: 'Out of Stock',
    rating: 4.4,
  ),
  ProductModel(
    id: 'prod_5',
    categoryId: 'cat_fashion',
    name: 'Classic Leather Jacket',
    description: 'Crafted from 100% premium lambskin leather.',
    price: 120.00,
    imageUrl: 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=150',
    stock: 15,
    status: 'Active',
    rating: 4.6,
  ),
  ProductModel(
    id: 'prod_6',
    categoryId: 'cat_fashion',
    name: 'Minimalist Cotton Hoodie',
    description: 'Heavyweight organic cotton makes this standard hoodie incredibly cozy.',
    price: 39.99,
    imageUrl: 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=150',
    stock: 50,
    status: 'Active',
    rating: 4.3,
  ),
  ProductModel(
    id: 'prod_7',
    categoryId: 'cat_fashion',
    name: 'Premium Running Shoes',
    description: 'Engineered mesh upper delivers flexible breathability.',
    price: 110.00,
    imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=150',
    stock: 18,
    status: 'Active',
    rating: 4.7,
  ),
  ProductModel(
    id: 'prod_8',
    categoryId: 'cat_fashion',
    name: 'Aviator Polarized Sunglasses',
    description: 'Classic gold wireframe sunglasses with dark grey polarized lens.',
    price: 29.99,
    imageUrl: 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=150',
    stock: 35,
    status: 'Active',
    rating: 4.2,
  ),
  ProductModel(
    id: 'prod_9',
    categoryId: 'cat_grocery',
    name: 'Organic Premium Coffee Beans (1kg)',
    description: 'Handpicked Arabica coffee beans from single-estate farms in Colombia.',
    price: 24.99,
    imageUrl: 'https://images.unsplash.com/photo-1447933601403-0c6688de566e?w=150',
    stock: 30,
    status: 'Active',
    rating: 4.9,
  ),
  ProductModel(
    id: 'prod_10',
    categoryId: 'cat_grocery',
    name: 'Extra Virgin Olive Oil (500ml)',
    description: 'First cold-pressed olive oil from Greek Kalamata olives.',
    price: 15.49,
    imageUrl: 'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?w=150',
    stock: 20,
    status: 'Active',
    rating: 4.8,
  ),
];

final List<CustomerModel> dummyCustomers = [
  CustomerModel(id: 'c_1', name: 'John Doe', email: 'john.doe@example.com', phone: '+1 (555) 019-2834', totalOrders: 5, totalSpent: 759.50, status: 'Active'),
  CustomerModel(id: 'c_2', name: 'Jane Smith', email: 'jane.smith@example.com', phone: '+1 (555) 432-8711', totalOrders: 12, totalSpent: 1845.00, status: 'Active'),
  CustomerModel(id: 'c_3', name: 'Alice Johnson', email: 'alice.j@example.com', phone: '+1 (555) 888-2941', totalOrders: 2, totalSpent: 110.00, status: 'Active'),
  CustomerModel(id: 'c_4', name: 'Bob Brown', email: 'bob.b@example.com', phone: '+1 (555) 777-1029', totalOrders: 0, totalSpent: 0.00, status: 'Blocked'),
  CustomerModel(id: 'c_5', name: 'Charlie Green', email: 'charlie@example.com', phone: '+1 (555) 321-4567', totalOrders: 7, totalSpent: 420.30, status: 'Active'),
];

final List<OrderModel> dummyOrders = [
  OrderModel(
    id: 'o_1',
    orderNumber: 'ORD-74921',
    customerName: 'John Doe',
    customerEmail: 'john.doe@example.com',
    customerPhone: '+1 (555) 019-2834',
    shippingAddress: '128 Elegant Avenue, San Francisco, CA',
    paymentMethod: 'Credit Card',
    paymentStatus: 'Paid',
    orderStatus: 'Delivered',
    totalAmount: 209.99,
    createdAt: DateTime.now().subtract(const Duration(days: 3)),
    items: [
      OrderItemModel(productId: 'prod_1', productName: 'Wireless Noise-Cancelling Headphones', imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=150', quantity: 1, price: 199.99)
    ],
  ),
  OrderModel(
    id: 'o_2',
    orderNumber: 'ORD-10943',
    customerName: 'Jane Smith',
    customerEmail: 'jane.smith@example.com',
    customerPhone: '+1 (555) 432-8711',
    shippingAddress: '42 Main St, New York, NY',
    paymentMethod: 'PayPal',
    paymentStatus: 'Paid',
    orderStatus: 'Processing',
    totalAmount: 324.98,
    createdAt: DateTime.now().subtract(const Duration(days: 1)),
    items: [
      OrderItemModel(productId: 'prod_2', productName: 'Super AMOLED Smart Watch', imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=150', quantity: 1, price: 149.99),
      OrderItemModel(productId: 'prod_5', productName: 'Classic Leather Jacket', imageUrl: 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=150', quantity: 1, price: 120.00),
    ],
  ),
  OrderModel(
    id: 'o_3',
    orderNumber: 'ORD-33108',
    customerName: 'Alice Johnson',
    customerEmail: 'alice.j@example.com',
    customerPhone: '+1 (555) 888-2941',
    shippingAddress: '99 Broad Way, Seattle, WA',
    paymentMethod: 'Google Pay',
    paymentStatus: 'Pending',
    orderStatus: 'Pending',
    totalAmount: 89.99,
    createdAt: DateTime.now(),
    items: [
      OrderItemModel(productId: 'prod_3', productName: 'Mechanical Gaming Keyboard', imageUrl: 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=150', quantity: 1, price: 89.99)
    ],
  ),
];
