import 'package:flutter/material.dart';

import '../../utils/appColors.dart';

class InventoryScreen extends StatelessWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              /// HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.arrow_back_ios_rounded),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "Inventory",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// TOP BANNER
              inventoryBanner(),

              const SizedBox(height: 16),

              /// STATS
              Row(
                children: [
                  Expanded(
                    child: statsCard(
                      "156",
                      "Products",
                      Icons.inventory_2,
                      Colors.green,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: statsCard(
                      "12",
                      "Low Stock",
                      Icons.warning_amber,
                      Colors.orange,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: statsCard(
                      "5",
                      "Out Stock",
                      Icons.cancel,
                      Colors.red,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              /// SEARCH
              searchBar(),

              const SizedBox(height: 16),

              /// LIST
              Expanded(
                child: ListView(
                  children: [
                    inventoryCard(
                      image: "assets/images/onwheelsdigital_logo.jpg",
                      title: "Car Battery",
                      subtitle: "Exide • 12V 60Ah",
                      qty: "25",
                      lowStock: false,
                    ),

                    inventoryCard(
                      image: "assets/images/onwheelsdigital_logo.jpg",
                      title: "Tyre 205/55 R16",
                      subtitle: "MRF • Tubeless",
                      qty: "10",
                      lowStock: false,
                    ),

                    inventoryCard(
                      image: "assets/images/car_parts.avif",
                      title: "Engine Oil 5W-30",
                      subtitle: "Mobil • Synthetic",
                      qty: "48",
                      lowStock: false,
                    ),

                    inventoryCard(
                      image: "assets/images/car_parts.avif",
                      title: "Brake Pad Set",
                      subtitle: "Brembo • Front & Rear",
                      qty: "7",
                      lowStock: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget inventoryCard({
    required String image,
    required String title,
    required String subtitle,
    required String qty,
    required bool lowStock,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),

      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(image, height: 80, width: 80, fit: BoxFit.cover),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(subtitle, style: const TextStyle(color: Colors.grey)),

                const SizedBox(height: 6),

                Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 10,
                      color: lowStock ? Colors.orange : Colors.green,
                    ),

                    const SizedBox(width: 5),

                    Text(lowStock ? "Low Stock" : "In Stock"),
                  ],
                ),
              ],
            ),
          ),

          Column(
            children: [
              Text(
                qty,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Text("pcs"),

              const SizedBox(height: 8),

              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ],
      ),
    );
  }

  Widget searchBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 55,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),

            child: const TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                prefixIcon: Icon(Icons.search),
                hintText: "Search inventory...",
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Container(
          height: 55,
          width: 55,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(Icons.tune),
        ),
      ],
    );
  }

  Widget statsCard(String value, String title, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        children: [
          Icon(icon, color: color),

          const SizedBox(height: 10),

          Text(
            value,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),

          Text(title),
        ],
      ),
    );
  }

  Widget inventoryBanner() {
    return Container(
      height: 160,
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
        ),
        borderRadius: BorderRadius.circular(24),
      ),

      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Total Products", style: TextStyle(color: Colors.white70)),

                SizedBox(height: 8),

                Text(
                  "156",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text("In Stock", style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          Image.asset("assets/images/splash_logo.png", width: 120),
        ],
      ),
    );
  }
}
