import 'package:flutter/material.dart';

class DashboardData extends StatelessWidget {
  const DashboardData({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FF),
      body: Center(
        child: Hero(
          tag: "dashboard_icon",
          child: Icon(Icons.list_alt, size: 100, color: Colors.grey.shade400),
        ),
      ),
    );
  }
}
