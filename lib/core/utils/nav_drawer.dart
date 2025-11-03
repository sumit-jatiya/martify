import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:martify/core/utils/admin_app_bar.dart';
import 'package:martify/features/admin/analytics/screens/product_analytics_screen.dart';
import 'package:martify/features/buyer/controllers/product_controller.dart';
import 'package:martify/features/buyer/orders/my_orders_screen.dart';
import 'package:martify/features/buyer/screens/cart_screen.dart' hide CartScreen;
import 'package:martify/features/buyer/screens/order_screen.dart';
import 'package:martify/features/common/screens/user_preferences_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/buyer/orders/checkout_screen.dart';
import '../../features/buyer/profile/profile_screen.dart';
import '../../features/buyer/orders/order_success_screen.dart';
import '../../features/buyer/wishlist/wishlist_screen.dart';
import '../../features/buyer/cart/cart_screen.dart';
import '../../features/buyer/home/home_screen.dart';

class CommonDrawer extends ConsumerWidget {
  const CommonDrawer({super.key});

  @override
  Widget build(BuildContext context ,WidgetRef ref) {
    // final product = ref.watch(Producc);
    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      backgroundColor: Colors.white,
      child: Column(
        children: [
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            accountName: Text("John Doe"),
            accountEmail: Text("johndoe@gmail.com"),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 40, color: Colors.blue),
            ),
          ),

       /*   _buildTile(
            context,
            icon: Icons.home_rounded,
            title: 'Home',
            route: const HomeScreen(),
          ),*/

          _buildTile(
            context,
            icon: Icons.shopping_cart_rounded,
            title: 'My Cart',
            route: const CartScreen(),
          ),

          _buildTile(
            context,
            icon: Icons.favorite_rounded,
            title: 'Wishlist',
            route: const WishlistScreen(),
          ),

          _buildTile(
            context,
            icon: Icons.shopping_bag_rounded,
            title: 'My Orders',
            route: const MyOrdersScreen(),
            // route: CheckoutScreen(
            //   userId: "currentUserId", // ✅ replace with your logged-in user ID
            //   productId: product.id,
            //   productName: product.name,
            //   price: product.price,
            //   imageUrl: product.imageUrl,
            // ),
          ),

          _buildTile(
            context,
            icon: Icons.person_rounded,
            title: 'Profile',
            route: const ProfileScreen(),
          ),
          _buildTile(
            context,
            icon: Icons.settings,
            title: 'Settings',
            route: const UserPreferencesScreen(),
          ),
          const Divider(thickness: 1, height: 30),

          ListTile(
            leading: const FaIcon(FontAwesomeIcons.rightFromBracket, color: Colors.redAccent),
            title: const Text("Logout", style: TextStyle(fontWeight: FontWeight.w600)),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const SignInScreen()),
              );
            },
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.person, color: Colors.redAccent),
            title: const Text("Admin ", style: TextStyle(fontWeight: FontWeight.w600)),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const AdminAppBar()),
              );
            },
          ),

          const Spacer(),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "© 2025 Martify",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 Reusable Drawer Tile
  Widget _buildTile(BuildContext context, {required IconData icon, required String title, required Widget route}) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueAccent),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => route));
      },
    );
  }
}
