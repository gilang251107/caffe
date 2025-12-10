import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'darkmode.dart';
import 'pages/home_page.dart';
import 'pages/menu_page.dart';
import 'pages/order_page.dart';
import 'pages/profile_page.dart';
import 'pages/contact_page.dart';

class DashboardMain extends StatefulWidget {
  final String name;

  const DashboardMain({super.key, required this.name});

  @override
  State<DashboardMain> createState() => _DashboardMainState();
}

class _DashboardMainState extends State<DashboardMain> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);

    final pages = [
      HomePage(),
      MenuPage(),
      const OrderPage(),
      const ProfilePage(),
      const ContactPage(),
    ];

    return Scaffold(
      body: Row(
        children: [
          // LEFT NAV
          Container(
            width: 85,
            color: const Color(0xFF5C3A21),
            child: Column(
              children: [
                const SizedBox(height: 30),
                const Icon(Icons.coffee, color: Colors.white, size: 40),
                const SizedBox(height: 30),

                _navItem(Icons.home, "Home", 0),
                _navItem(Icons.local_cafe, "Menu", 1),
                _navItem(Icons.shopping_cart, "Cart ", 2),
                _navItem(Icons.person, "Profile", 3),
                _navItem(Icons.phone, "Contact", 4),

                const Spacer(),
              ],
            ),
          ),

          Expanded(
            child: Column(
              children: [
                // TOP BAR
                Container(
                  height: 65,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: const BoxDecoration(color: Color(0xFF5C3A21)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Coffee Store",
                        style: const TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      IconButton(
                        icon: Icon(
                          theme.isDark ? Icons.light_mode : Icons.dark_mode,
                          color: Colors.white,
                          size: 28,
                        ),
                        onPressed: () => theme.toggleTheme(),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: pages[_index],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    bool active = _index == index;

    return GestureDetector(
      onTap: () => setState(() => _index = index),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Column(
          children: [
            Icon(icon, size: 28, color: active ? Colors.amber : Colors.white),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: active ? Colors.amber : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
