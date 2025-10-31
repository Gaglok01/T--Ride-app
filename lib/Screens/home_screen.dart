import 'package:flutter/material.dart';
import 'package:t_ride/Screens/CourierScreen.dart';
import 'package:t_ride/Screens/DelieveryScreen.dart';
import 'package:t_ride/Screens/FoodScreen.dart';
import 'package:t_ride/Screens/RentalScreen.dart';
import 'package:t_ride/Screens/RideBookScreen.dart';
import 'package:t_ride/Screens/ShopScreen.dart';
import 'package:t_ride/Screens/map_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // Bottom nav (keeps selected state)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ---------- Header (responsive: wraps when needed) ----------
                LayoutBuilder(builder: (context, constraints) {
                  return Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 42,
                            width: 42,
                            decoration: BoxDecoration(
                              color: Colors.yellow[700],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Center(
                              child: Text(
                                "T",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 22,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            "T-Ride",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),

                      // right-side icons: keep them in a min Row so they won't push past bounds
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(
                            onTap: (){
                                 Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const FoodScreen()),
                        );
                        },
                            child: _headerIcon("Eats",
                                                    
                             Icons.fastfood_outlined),
                          ),
                          const SizedBox(width: 12),
                          InkWell(
                            onTap: () {
                                 Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const ShopScreen()),
                        );
                        },
                            child: _headerIcon("Shops", Icons.shopping_bag_outlined)),
                          const SizedBox(width: 12),
                          InkWell(
                            onTap: () {
                                 Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const CourierScreen()),
                        );
                        },
                            child: _headerIcon("Courier", Icons.local_shipping_outlined)),
                        ],
                      ),
                    ],
                  );
                }),

                const SizedBox(height: 20),

                // ---------- Search Bar ----------
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: Colors.grey),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          decoration: const InputDecoration(
                            hintText: "Where do you want to go?",
                            border: InputBorder.none,
                          ),
                          onTap: () {
                            // search action (optional)
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.mic_none, color: Colors.black54),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // ---------- Recent ----------
                const Text(
                  "Recent",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                _recentTile("Gabrielle Street"),
                _recentTile("Westwood Mall"),
                _recentTile("65 Rover Avenue"),

                const SizedBox(height: 24),

                // ---------- Our Services title ----------
                const Text(
                  "Our Services",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 14),

                // ---------- Services (horizontal scroll to avoid overflow) ----------
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _serviceCard(
                        icon: Icons.local_taxi,
                        label: "Ride",
                        color: Colors.amber.shade600,
                        onTap: (){
                                 Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const MapScreen()),
                        );
                        },
                      ),
                      const SizedBox(width: 12),
                      _serviceCard(
                        icon: Icons.fastfood,
                        label: "Food",
                        color: Colors.green.shade400,
                        onTap: () {
                                 Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const FoodScreen()),
                        );
                        },
                      ),
                      const SizedBox(width: 12),
                      _serviceCard(
                        icon: Icons.delivery_dining,
                        label: "Delivery",
                        color: Colors.blue.shade400,
                        onTap: () {
                                 Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const DelieveryScreen()),
                        );
                        },
                      ),
                      const SizedBox(width: 12),
                      _serviceCard(
                        icon: Icons.home_work_outlined,
                        label: "Rentals",
                        color: Colors.brown.shade400,
                        onTap: () {
                                 Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const RentalScreen()),
                        );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                // ---------- Main Promo / Banner (responsive with LayoutBuilder) ----------
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.yellow[100],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: LayoutBuilder(builder: (context, constraints) {
                    final isNarrow = constraints.maxWidth < 360;
                    if (isNarrow) {
                      // Stack vertically for very narrow screens
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Get a ride in minutes",
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: () {
                              {
                                 Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const RideBookScreen()),
                        );
                        }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.yellow[700],
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                            child: const Text("Book now", style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(height: 12),
                          Center(
                            child: Image.network(
                              "https://i.imgur.com/GPpnszs.png",
                              height: 100,
                              fit: BoxFit.contain,
                              errorBuilder: (c, e, s) => const Icon(Icons.directions_car, size: 60, color: Colors.grey),
                            ),
                          ),
                        ],
                      );
                    } else {
                      // Side-by-side for normal screens
                      return Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Get a ride in minutes",
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 8),
                                ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.yellow[700],
                                    foregroundColor: Colors.black,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                  ),
                                  child: const Text("Book now", style: TextStyle(fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          SizedBox(
                            width: 110,
                            child: Image.network(
                              "https://i.imgur.com/GPpnszs.png",
                              height: 90,
                              fit: BoxFit.contain,
                              errorBuilder: (c, e, s) => const Icon(Icons.directions_car, size: 60, color: Colors.grey),
                            ),
                          ),
                        ],
                      );
                    }
                  }),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------- Small utils / widgets ----------

  static Widget _headerIcon(String title, IconData icon) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.black, size: 22),
        const SizedBox(height: 4),
        Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }

  static Widget _recentTile(String title) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.location_on_outlined, color: Colors.black),
      title: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
    );
  }

  Widget _serviceCard({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 88,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
