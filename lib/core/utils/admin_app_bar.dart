import 'package:flutter/material.dart';
import 'package:martify/features/admin/analytics/screens/product_analytics_screen.dart';
import 'package:martify/features/admin/orders/screens/admin_orders_screen.dart';
import 'package:martify/features/admin/products/product_list_screen.dart';
import 'package:martify/features/admin/settings/screens/admin_settings_screen.dart';
import 'package:martify/features/admin/users/screens/user_detail_screen.dart';
import 'package:sidebarx/sidebarx.dart';

// Import your actual admin dashboard screen
import 'package:martify/features/admin/dashboard/dashboard_screen.dart';

import '../../features/admin/products/add_edit_product_screen.dart';
// ====== COLORS ======
const primaryColor = Color(0xFF6252DA);
const canvasColor = Color(0xFF2E2E48);
const scaffoldBackgroundColor = Color(0xFF7777B6);

// ====== MAIN ADMIN APP BAR WIDGET ======
class AdminAppBar extends StatefulWidget {
  const AdminAppBar({Key? key}) : super(key: key);

  @override
  State<AdminAppBar> createState() => _AdminAppBarState();
}

class _AdminAppBarState extends State<AdminAppBar> {
  final _controller = SidebarXController(selectedIndex: 0, extended: true);
  final _key = GlobalKey<ScaffoldState>();

  Widget _getScreenByIndex(int index) {
    switch (index) {
      case 0:
        return const AdminDashboardScreen();
      case 1:
        return const ProductAnalyticsScreen();
      case 2:
        return const AdminProductsScreen();
      case 3:
        return const AdminOrdersScreen();
      case 4:
        return const UserDetailScreen(userId: 'pH1NAS8ot8ZiJ5gXDjh633NXnla2',);
      case 5:
        return const AdminSettingsScreen();
      default:
        return const AdminDashboardScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.width < 700;

    return SafeArea(
      child: Scaffold(
        key: _key,
        backgroundColor: scaffoldBackgroundColor,
        appBar: isSmallScreen
            ? AppBar(
          backgroundColor: primaryColor,
          title: const Text('Admin Panel'),
          leading: IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => _key.currentState?.openDrawer(),
          ),
        )
            : null,
        drawer: isSmallScreen ? SideBarXExample(controller: _controller) : null,
        body: Row(
          children: [
            if (!isSmallScreen)
              SideBarXExample(
                controller: _controller,
              ),
            Expanded(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  final screen = _getScreenByIndex(_controller.selectedIndex);
                  _key.currentState?.closeDrawer();
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) =>
                        FadeTransition(opacity: animation, child: child),
                    child: screen,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ====== SIDEBAR COMPONENT ======
class SideBarXExample extends StatelessWidget {
  const SideBarXExample({Key? key, required SidebarXController controller})
      : _controller = controller,
        super(key: key);

  final SidebarXController _controller;

  @override
  Widget build(BuildContext context) {
    return SidebarX(
      controller: _controller,
      theme: const SidebarXTheme(
        decoration: BoxDecoration(
          color: canvasColor,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        selectedTextStyle: TextStyle(color: Colors.white),
      ),
      extendedTheme: const SidebarXTheme(width: 250),
      footerDivider:
      Divider(color: Colors.white54, height: 1, thickness: 0.3),
      headerBuilder: (context, extended) {
        return const Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white24,
                child: Icon(Icons.person, color: Colors.white, size: 40),
              ),
              SizedBox(height: 10),
              Text(
                'Admin Panel',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        );
      },
      items: const [
        SidebarXItem(icon: Icons.dashboard, label: 'Dashboard'),
        SidebarXItem(icon: Icons.analytics, label: 'Analytics'),
        SidebarXItem(icon: Icons.production_quantity_limits, label: 'Products'),
        SidebarXItem(icon: Icons.open_in_full_rounded, label: 'Order'),
        SidebarXItem(icon: Icons.supervised_user_circle_sharp, label: 'Users'),
        SidebarXItem(icon: Icons.settings, label: 'Settings'),
      ],
    );
  }
}
