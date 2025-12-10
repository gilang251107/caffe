// lib/pages/menu_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../providers/favorite_provider.dart';
import '../providers/order_provider.dart';
import 'product_detail_page.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  final List<Map<String, dynamic>> products = const [
    {
      "name": "Cappuccino",
      "price": 16000,
      "rating": 4.8,
      "desc": "Cappuccino creamy dengan foam lembut.",
      "img": "https://images.pexels.com/photos/312418/pexels-photo-312418.jpeg",
    },
    {
      "name": "Caffe Latte",
      "price": 16000,
      "rating": 4.8,
      "desc": "Perpaduan espresso dan steamed milk.",
      "img": "https://images.pexels.com/photos/214333/pexels-photo-214333.jpeg",
    },
    {
      "name": "Mocha",
      "price": 15000,
      "rating": 4.0,
      "desc": "Mocha pekat dengan aroma kuat.",
      "img":
          "https://images.pexels.com/photos/2396220/pexels-photo-2396220.jpeg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: products.map((p) => _productCard(context, p)).toList(),
      ),
    );
  }

  Widget _productCard(BuildContext context, Map<String, dynamic> product) {
    final favorite = Provider.of<FavoriteProvider>(context);
    final isFavorite = favorite.isFavorite(product["name"]);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(2, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          /// FOTO PRODUK
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.network(
              product["img"],
              width: 110,
              height: 110,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 14),

          /// INFO PRODUK
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductDetailPage(product: product),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product["name"],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  /// RATING
                  Row(
                    children: List.generate(5, (i) {
                      final rating = product["rating"];
                      return Icon(
                        i < rating.round() ? Icons.star : Icons.star_border,
                        size: 18,
                        color: Colors.amber,
                      );
                    }),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "Rp ${product["price"]}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// FAVORITE + ADD TO CART + ADD ORDER
          Column(
            children: [
              IconButton(
                onPressed: () {
                  final prev = isFavorite;
                  favorite.toggleFavorite(product);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        prev
                            ? "${product["name"]} dihapus dari favorit"
                            : "${product["name"]} ditambahkan ke favorit",
                      ),
                    ),
                  );
                },
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: Colors.red,
                  size: 26,
                ),
              ),

              IconButton(
                onPressed: () {
                  /// ADD TO CART
                  Provider.of<CartProvider>(
                    context,
                    listen: false,
                  ).addToCart(product);

                  /// ADD ORDER (INI BAGIAN PENTING!)
                  Provider.of<OrderProvider>(
                    context,
                    listen: false,
                  ).addOrder(product);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "${product["name"]} ditambahkan ke keranjang & order",
                      ),
                    ),
                  );
                },
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
