import 'package:flutter/material.dart';

import '../../utils/appColors.dart';

class ServiceScreen extends StatelessWidget {
  const ServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 10),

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
                    "Services",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// SEARCH
              Row(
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
                          hintText: "Search services...",
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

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
              ),

              const SizedBox(height: 20),

              /// CATEGORY
              SizedBox(
                height: 42,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    categoryChip("All", true),
                    categoryChip("Car Wash", false),
                    categoryChip("Engine", false),
                    categoryChip("Oil", false),
                    categoryChip("Battery", false),
                    categoryChip("Tyres", false),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// LIST
              Expanded(
                child: ListView(
                  children: [
                    serviceCard(
                      image: "assets/images/onwheelsdigital_logo.jpg",
                      title: "Premium Car Wash",
                      subtitle: "Exterior & Interior Clean",
                      rating: "4.8",
                      reviews: "320",
                      price: "₹499",
                    ),

                    serviceCard(
                      image: "assets/images/car_parts.avif",
                      title: "Engine Checkup",
                      subtitle: "Complete Inspection",
                      rating: "4.7",
                      reviews: "210",
                      price: "₹799",
                    ),

                    serviceCard(
                      image: "assets/images/onwheelsdigital_logo.jpg",
                      title: "Oil Change",
                      subtitle: "Premium Quality Oil",
                      rating: "4.9",
                      reviews: "450",
                      price: "₹699",
                    ),
                    serviceCard(
                      image: "assets/images/car_parts.avif",
                      title: "Engine Checkup",
                      subtitle: "Complete Inspection",
                      rating: "4.7",
                      reviews: "210",
                      price: "₹799",
                    ),

                    serviceCard(
                      image: "assets/images/onwheelsdigital_logo.jpg",
                      title: "Oil Change",
                      subtitle: "Premium Quality Oil",
                      rating: "4.9",
                      reviews: "450",
                      price: "₹699",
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

  Widget categoryChip(String text, bool selected) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        gradient: selected
            ? const LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
              )
            : null,
        color: selected ? null : Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: selected ? Colors.white : AppColors.secondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget serviceCard({
    required String image,
    required String title,
    required String subtitle,
    required String rating,
    required String reviews,
    required String price,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 10),
        ],
      ),

      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.asset(
              image,
              height: 110,
              width: 110,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(subtitle, style: const TextStyle(color: Colors.grey)),

                const SizedBox(height: 10),

                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 18),

                    Text("$rating ($reviews)"),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.secondary,
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),

                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.primary, AppColors.secondary],
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),

                      child: const Text(
                        "Book Now",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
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
}
