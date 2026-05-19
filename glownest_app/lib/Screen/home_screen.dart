import 'package:flutter/material.dart';
import 'package:glownest_app/Screen/booking_screen.dart';
import 'package:glownest_app/Screen/profile_screen.dart';
import 'package:glownest_app/Screen/services_screen.dart';
import 'package:glownest_app/Screen/stylist_screen.dart';
import 'package:glownest_app/utils/colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final List<Widget> pages = [
    const HomeContent(),
    const ServicesScreen(),
    const BookingScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        selectedItemColor: AppColors.primary,

        unselectedItemColor: Colors.grey,

        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

          BottomNavigationBarItem(icon: Icon(Icons.spa), label: "Services"),

          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: "Booking",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: const [
                      Text(
                        "Hello Beautiful ✨",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 5),

                      Text(
                        "Find your perfect beauty service",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),

                  CircleAvatar(
                    radius: 28,
                    backgroundColor: AppColors.secondary,

                    child: const Icon(Icons.person, color: AppColors.primary),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),

                  boxShadow: [
                    BoxShadow(
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),

                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search services...",

                    prefixIcon: const Icon(
                      Icons.search,
                      color: AppColors.primary,
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Container(
                height: 180,
                width: double.infinity,

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.gradient1, AppColors.gradient2],
                  ),

                  borderRadius: BorderRadius.circular(30),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    mainAxisAlignment: MainAxisAlignment.center,

                    children: const [
                      Text(
                        "Get 30% OFF",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(
                        "For Bridal Makeover Package",
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: const [
                  Text(
                    "Services",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  Text("See All", style: TextStyle(color: AppColors.primary)),
                ],
              ),

              const SizedBox(height: 20),

              SizedBox(
                height: 130,

                child: ListView(
                  scrollDirection: Axis.horizontal,

                  children: [
                    serviceCard("Hair Cut", Icons.content_cut),

                    serviceCard("Makeup", Icons.face),

                    serviceCard("Spa", Icons.spa),

                    serviceCard("Facial", Icons.brush),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "Popular Stylists",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 15),

              stylistCard(context, "Sarah Khan", "Makeup Artist", "4.9"),

              stylistCard(context, "Mim Akter", "Hair Specialist", "4.8"),
            ],
          ),
        ),
      ),
    );
  }

  Widget serviceCard(String title, IconData icon) {
    return Container(
      width: 110,
      margin: const EdgeInsets.only(right: 15),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),

        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: AppColors.secondary,

            child: Icon(icon, color: AppColors.primary, size: 30),
          ),

          const SizedBox(height: 10),

          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget stylistCard(
    BuildContext context,
    String name,
    String role,
    String rating,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),

      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),

      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColors.secondary,

            child: const Icon(Icons.person, size: 35, color: AppColors.primary),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(role),

                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 18),

                    Text(rating),
                  ],
                ),
              ],
            ),
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),

            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StylistScreen()),
              );
            },

            child: const Text("Book"),
          ),
        ],
      ),
    );
  }
}
