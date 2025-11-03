import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:martify/features/admin/dashboard/dashboard_screen.dart';
import 'package:martify/features/buyer/orders/my_orders_screen.dart';
import '../../features/buyer/cart/cart_screen.dart';
import '../../features/buyer/home/home_screen.dart';
import '../../features/buyer/profile/profile_screen.dart';
import '../../features/buyer/wishlist/wishlist_screen.dart';
class ModernBottomNav extends StatefulWidget {
  const ModernBottomNav({super.key});

  @override
  State<ModernBottomNav> createState() => _ModernBottomNavState();
}

class _ModernBottomNavState extends State<ModernBottomNav> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const AdminDashboardScreen(),
    const CartScreen(),
    const MyOrdersScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _screens[_selectedIndex], // ✅ FIXED: no assignment here

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Open AI tools / cart / quick action
          //     Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context)=> SmartAssistantScreen()));

        },
        backgroundColor: const Color(0xFF6C63FF),
        elevation: 6,
        child: const Icon(Icons.auto_awesome, color: Colors.white, size: 30),
      ),

      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withOpacity(0.6),
                  Colors.white.withOpacity(0.2),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: GNav(
                  rippleColor: Colors.grey.shade200,
                  hoverColor: Colors.grey.shade100,
                  gap: 8,
                  activeColor: Colors.white,
                  iconSize: 26,
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  duration: const Duration(milliseconds: 400),
                  tabBackgroundGradient: const LinearGradient(
                    colors: [Color(0xFF8A2BE2), Color(0xFF6C63FF)],
                  ),
                  color: Colors.black54,
                  tabs: const [
                    GButton(icon: Icons.home_rounded, text: 'Home'),
                    GButton(icon: Icons.share, text: 'Share'),
                    GButton(icon: Icons.shopping_cart_outlined, text: 'Cart'),
                    GButton(icon: Icons.warehouse_outlined, text: 'Orders'),
                  ],
                  selectedIndex: _selectedIndex,
                  onTabChange: (index) {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
