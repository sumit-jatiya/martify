
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseConstants {
  // USER SIDE
  static const usersCollection = 'users';
  static const cartSubCollection = 'cart';
  static const wishlistField = 'wishlist';
  static const addressField = 'address';

  // PRODUCT SIDE
  static const productsCollection = 'products';
  static const categoriesCollection = 'categories';
  static const reviewsCollection = 'reviews';
  static const couponsCollection = 'coupons';

  // ORDERS
  static const ordersCollection = 'orders';

  // ADMIN SIDE
  static const analyticsCollection = 'analytics';
  static const dashboardDoc = 'dashboard';
  static const settingsCollection = 'settings';
  static const generalSettingsDoc = 'general';
  static const paymentSettingsDoc = 'payment';
  static const shippingSettingsDoc = 'shipping';

  // NOTIFICATIONS
  static const notificationsCollection = 'notifications';
}



class FirestoreCollections {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // 🔹 USERS
  static CollectionReference<Map<String, dynamic>> usersCollection =
  _firestore.collection('users');

  // 🔹 PRODUCTS
  static CollectionReference<Map<String, dynamic>> productsCollection =
  _firestore.collection('products');

  // 🔹 ORDERS
  static CollectionReference<Map<String, dynamic>> ordersCollection =
  _firestore.collection('orders');

  // 🔹 CATEGORIES
  static CollectionReference<Map<String, dynamic>> categoriesCollection =
  _firestore.collection('categories');

  // 🔹 SETTINGS
  static CollectionReference<Map<String, dynamic>> settingsCollection =
  _firestore.collection('settings');

  // 🔹 ADMIN DATA
  static CollectionReference<Map<String, dynamic>> adminCollection =
  _firestore.collection('admin');

  // 🔹 NOTIFICATIONS
  static CollectionReference<Map<String, dynamic>> notificationsCollection =
  _firestore.collection('notifications');
}
