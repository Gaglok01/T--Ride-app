import 'package:flutter/material.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFFFD60A);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.menu, color: Colors.black, size: 28),
                  Row(
                    children: [
                      Image.asset(
                        "assets/images/burget.png",
                        height: 24,
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        "Shoer.lk",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const Icon(Icons.search, color: Colors.black, size: 26),
                ],
              ),
              const SizedBox(height: 20),

              // Popular Products Title
              const Text(
                "Popular Products",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),

              // Brand Buttons Row
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _brandButton("Nike", primaryColor),
                    _brandButton("Adidas", Colors.grey.shade200),
                    _brandButton("Puma", Colors.grey.shade200),
                    _brandButton("Uban", Colors.grey.shade200),
                    _brandButton("All", Colors.grey.shade200),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Sort by
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 1),
                  Row(
                    children: const [
                      Text("Sort by", style: TextStyle(fontWeight: FontWeight.w500)),
                      Icon(Icons.arrow_drop_down),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 15),

              // Product Grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.75,
                children: [
                  _productCard(
                    image: "assets/images/burget.png",
                    title: "Casual Brown",
                    price: "\$23.09",
                    rating: "4.7",
                    color: primaryColor,
                  ),
                  _productCard(
                    image: "assets/images/car.png",
                    title: "Casual Blue",
                    price: "\$12.09",
                    rating: "4.4",
                    color: primaryColor,
                  ),
                  _productCard(
                    image: "assets/images/burget.png",
                    title: "Sport leather",
                    price: "\$33.29",
                    rating: "4.9",
                    color: primaryColor,
                  ),
                  _productCard(
                    image: "assets/images/car.png",
                    title: "Sport ride white",
                    price: "\$13.54",
                    rating: "4.3",
                    color: primaryColor,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _brandButton(String label, Color color) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: color == const Color(0xFFFFD60A) ? Colors.black : Colors.grey[700],
        ),
      ),
    );
  }

  static Widget _productCard({
    required String image,
    required String title,
    required String price,
    required String rating,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Rating + Heart
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  rating,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Icon(Icons.favorite_border, color: Colors.black54),
            ],
          ),
          const SizedBox(height: 8),

          // Product image
          Expanded(
            child: Center(
              child: Image.asset(image, height: 70, fit: BoxFit.contain),
            ),
          ),
          const SizedBox(height: 8),

          // Product info
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          const Text(
            "Lorem ipsum is placeholder text.",
            style: TextStyle(fontSize: 11, color: Colors.grey),
            maxLines: 2,
          ),
          const SizedBox(height: 6),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                price,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  "Add",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
