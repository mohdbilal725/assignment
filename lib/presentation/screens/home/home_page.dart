import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔍 Search Bar
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search products...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white70,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // 📂 Categories
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  _CategoryItem(icon: Icons.phone_iphone, label: "Mobiles"),
                  _CategoryItem(icon: Icons.laptop, label: "Laptops"),
                  _CategoryItem(icon: Icons.watch, label: "Watches"),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 🛒 Products (just simple cards)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: const [
                  _ProductCard(name: "iPhone 14", price: "\$999"),
                  SizedBox(height: 12),
                  _ProductCard(name: "MacBook Pro", price: "\$1999"),
                  SizedBox(height: 12),
                  _ProductCard(name: "Smart Watch", price: "\$299"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 🔹 Category Item (icon + text)
class _CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _CategoryItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: Colors.white,
          child: Icon(icon, color: Colors.orange),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

// 🔹 Product Card (very simple)
class _ProductCard extends StatelessWidget {
  final String name;
  final String price;

  const _ProductCard({required this.name, required this.price});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.shopping_bag, color: Colors.orange, size: 36),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(price, style: const TextStyle(color: Colors.orange)),
        trailing: const Icon(Icons.add_shopping_cart, color: Colors.orange),
      ),
    );
  }
}
