import 'package:flutter/material.dart';

class RentalScreen extends StatelessWidget {
  const RentalScreen({super.key});

  static const Color primaryColor = Color(0xFFFFD60A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Top Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          color: Colors.black54, size: 22),
                      const SizedBox(width: 6),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("Your Location",
                              style:
                                  TextStyle(fontSize: 12, color: Colors.black54)),
                          Text("Karachi, Pakistan",
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage(
                         "assets/images/car.png"),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // 🔹 Promotion Card
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Taste the Classy with our New",
                              style:
                                  TextStyle(fontSize: 12, color: Colors.black54)),
                          const SizedBox(height: 4),
                          const Text("Mercedes Addition",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          const Text("Extra offer for Exclusive Members",
                              style:
                                  TextStyle(fontSize: 12, color: Colors.black54)),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: primaryColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text("Check Now",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 12)),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Image.asset(
                        "assets/images/car.png",
                        height: 100,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stack) =>
                            const Icon(Icons.error),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Map Section
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                    "assets/images/car.png",
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) =>
                      const Icon(Icons.error, size: 50),
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Brand Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("Choose By Brand",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text("View All",
                      style: TextStyle(fontSize: 13, color: Colors.black54)),
                ],
              ),
              const SizedBox(height: 12),

              SizedBox(
                height: 60,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    BrandLogo(
                        url:
                              "assets/images/car.png"),
                    BrandLogo(
                        url:
                             "assets/images/car.png"),
                    BrandLogo(
                        url:
                              "assets/images/car.png"),
                    BrandLogo(
                        url:
                          "assets/images/car.png"),
                    BrandLogo(
                        url:
                            "assets/images/car.png"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Featured Cars
              const Text("Featured Cars",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 12),

              SizedBox(
                height: 220,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    CarCard(
                      image:
                          "assets/images/car.png",
                      name: "Porsche Carrera 911",
                      price: "\$1200/day",
                    ),
                    CarCard(
                      image:
                           "assets/images/car.png",
                      name: "Dodge Charger",
                      price: "\$950/day",
                    ),
                    CarCard(
                      image:
                      "assets/images/car.png",
                      name: "Audi A5",
                      price: "\$1100/day",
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
}

// 🔹 Brand Logo Widget
class BrandLogo extends StatelessWidget {
  final String url;
  const BrandLogo({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Image.asset(
        url,
        height: 40,
        width: 40,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stack) =>
            const Icon(Icons.error, color: Colors.red),
      ),
    );
  }
}

// 🔹 Car Card Widget
class CarCard extends StatelessWidget {
  final String image;
  final String name;
  final String price;
  const CarCard(
      {super.key, required this.image, required this.name, required this.price});

  static const Color primaryColor = Color(0xFFFFD60A);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(
              image,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) =>
                  const Icon(Icons.error, size: 40),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Row(
                  children: const [
                    Icon(Icons.star, color: Colors.amber, size: 16),
                    Icon(Icons.star, color: Colors.amber, size: 16),
                    Icon(Icons.star, color: Colors.amber, size: 16),
                    Icon(Icons.star_half, color: Colors.amber, size: 16),
                    Icon(Icons.star_border, color: Colors.amber, size: 16),
                  ],
                ),
                const SizedBox(height: 6),
                Text(price,
                    style: const TextStyle(
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
