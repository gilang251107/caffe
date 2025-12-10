import 'dart:async';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<String> sliderImages = [
    "https://images.pexels.com/photos/302899/pexels-photo-302899.jpeg",
    "https://images.pexels.com/photos/851555/pexels-photo-851555.jpeg",
    "https://images.pexels.com/photos/683039/pexels-photo-683039.jpeg",
  ];

  @override
  void initState() {
    super.initState();

    // Auto Slide Every 3 Seconds
    Timer.periodic(const Duration(seconds: 3), (timer) {
      if (!mounted) return;

      if (_currentPage < sliderImages.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 25),

          // -----------------------------------------
          // SLIDER MINIMALIS
          // -----------------------------------------
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                height: 160,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: sliderImages.length,
                  onPageChanged: (index) {
                    setState(() => _currentPage = index);
                  },
                  itemBuilder: (_, idx) {
                    return Image.network(sliderImages[idx], fit: BoxFit.cover);
                  },
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // DOTS INDICATOR
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              sliderImages.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: _currentPage == index ? 16 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? Colors.brown
                      : Colors.brown.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          // -----------------------------------------
          // BEST SELLER
          // -----------------------------------------
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Best Seller",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            height: 220,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 20),
              children: [
                _bestSellerItem(
                  "Cappuccino",
                  "https://images.pexels.com/photos/312418/pexels-photo-312418.jpeg",
                  4.9,
                ),
                _bestSellerItem(
                  "Caramel Latte",
                  "https://images.pexels.com/photos/214333/pexels-photo-214333.jpeg",
                  4.9,
                ),
                _bestSellerItem(
                  "Mocha",
                  "https://images.pexels.com/photos/2396220/pexels-photo-2396220.jpeg",
                  4,
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          // -----------------------------------------
          // TENTANG KAMI
          // -----------------------------------------
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Tentang Kami",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              "Coffee Store menyediakan kopi terbaik dengan cita rasa khas "
              "menggunakan biji kopi pilihan. Kami berkomitmen memberikan "
              "pengalaman minum kopi terbaik untuk pelanggan.",
              style: TextStyle(fontSize: 15, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  // -----------------------------------------
  // BEST SELLER CARD (DARK MODE READY)
  // -----------------------------------------
  Widget _bestSellerItem(String title, String img, double rating) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: 155,
      margin: const EdgeInsets.only(right: 18),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2E2E2E) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.5)
                : Colors.black.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              img,
              height: 110,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
                const SizedBox(height: 6),

                // STAR RATING
                Row(
                  children: [
                    buildStarRating(rating),
                    const SizedBox(width: 6),
                    Text(
                      rating.toStringAsFixed(1),
                      style: const TextStyle(
                        color: Colors.orangeAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // -----------------------------------------
  // GENERATE 5 STARS
  // -----------------------------------------
  Widget buildStarRating(double rating) {
    List<Widget> stars = [];

    for (int i = 1; i <= 5; i++) {
      if (rating >= i) {
        stars.add(const Icon(Icons.star, size: 16, color: Colors.orangeAccent));
      } else if (rating >= i - 0.5) {
        stars.add(
          const Icon(Icons.star_half, size: 16, color: Colors.orangeAccent),
        );
      } else {
        stars.add(
          const Icon(Icons.star_border, size: 16, color: Colors.orangeAccent),
        );
      }
    }
    return Row(children: stars);
  }
}
