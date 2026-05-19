import 'package:flutter/material.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  List<Map<String, dynamic>> stylists = [
    {"name": "Ayesha Rahman"},
    {"name": "Nusrat Jahan"},
    {"name": "Rafi Ahmed"},
  ];

  List<Map<String, dynamic>> bookings = [
    {"status": "Confirmed"},
    {"status": "Pending"},
    {"status": "Cancelled"},
    {"status": "Confirmed"},
  ];

  int get totalStylists => stylists.length;
  int get totalBookings => bookings.length;

  int get confirmedBookings =>
      bookings.where((b) => b["status"] == "Confirmed").length;

  int get pendingBookings =>
      bookings.where((b) => b["status"] == "Pending").length;

  int get cancelledBookings =>
      bookings.where((b) => b["status"] == "Cancelled").length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Dashboard")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Overview",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            GridView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              children: [
                _buildCard("Stylists", totalStylists.toString(), Colors.blue),
                _buildCard("Bookings", totalBookings.toString(), Colors.green),
                _buildCard(
                  "Confirmed",
                  confirmedBookings.toString(),
                  Colors.teal,
                ),
                _buildCard(
                  "Pending",
                  pendingBookings.toString(),
                  Colors.orange,
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              "Manage Stylists",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: stylists.length,
                itemBuilder: (context, index) {
                  final stylist = stylists[index];

                  return Card(
                    child: ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.person)),
                      title: Text(stylist["name"]),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          setState(() {
                            stylists.removeAt(index);
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 5),
          Text(title),
        ],
      ),
    );
  }
}
