import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 8),

          const Text(
            "Contact Us",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6D4C41),
            ),
          ),

          const SizedBox(height: 30),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF6D4C41).withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: const [
                ListTile(
                  leading: Icon(Icons.phone, color: Color(0xFF6D4C41)),
                  title: Text("Telepon"),
                  subtitle: Text("+62 821-1255-8650"),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.email, color: Color(0xFF6D4C41)),
                  title: Text("Email"),
                  subtitle: Text("coffestore@gmail.com"),
                ),
                Divider(),
                ListTile(
                  leading: Icon(Icons.location_on, color: Color(0xFF6D4C41)),
                  title: Text("Alamat"),
                  subtitle: Text("Jl. Megamendung"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
