import 'package:flutter/material.dart';

class DelieveryScreen extends StatelessWidget {
  const DelieveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFFFD60A);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.menu, color: Colors.black87),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.search, color: Colors.black87),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Rider Illustration
              Center(
                child: Image.network(
                  "https://cdn-icons-png.flaticon.com/512/3845/3845876.png",
                  height: 160,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 25),

              // Category Chips
              Container(
                height: 36,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    categoryChip("Burger", true, primaryColor),
                    categoryChip("Pizza", false, primaryColor),
                    categoryChip("Pasta", false, primaryColor),
                    categoryChip("Popular", false, primaryColor),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Title Section
              const Text(
                "Food Delivery",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Restaurant",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 10),

              // Rating line
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: LinearProgressIndicator(
                      value: 0.2,
                      color: primaryColor,
                      backgroundColor: Colors.grey.shade200,
                      minHeight: 5,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "2/10",
                    style: TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Food Cards Grid
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 2,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.78,
                children: [
                  foodCard(
                    image:
                        "https://images.unsplash.com/photo-1551782450-a2132b4ba21d",
                    title: "Cheesse Burger",
                    price: "\$05",
                  ),
                  foodCard(
                    image:
                        "https://images.unsplash.com/photo-1606755962773-0d25e52c7b93",
                    title: "Chezzy Burger",
                    price: "\$05",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Category Chip Widget
  Widget categoryChip(String label, bool selected, Color color) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? color : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: selected ? Colors.black : Colors.black54,
        ),
      ),
    );
  }

  // Food Card Widget
  Widget foodCard({
    required String image,
    required String title,
    required String price,
  }) {
    const primaryColor = Color(0xFFFFD60A);
    return Container(
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.25),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              image,
              height: 90,
              width: 90,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.fastfood,
                size: 60,
                color: Colors.black45,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 4),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.star, color: Colors.black54, size: 16),
              Icon(Icons.star, color: Colors.black54, size: 16),
              Icon(Icons.star, color: Colors.black54, size: 16),
              Icon(Icons.star_half, color: Colors.black54, size: 16),
              Icon(Icons.star_border, color: Colors.black54, size: 16),
            ],
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              price,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
