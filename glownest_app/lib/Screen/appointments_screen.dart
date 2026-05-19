import 'package:flutter/material.dart';

class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({super.key});

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  List<Map<String, dynamic>> appointments = [
    {
      "id": 1,
      "stylist": "Ayesha Rahman",
      "service": "Hair Cut",
      "date": "2026-05-20",
      "time": "10:00 AM",
      "status": "Confirmed",
    },
    {
      "id": 2,
      "stylist": "Nusrat Jahan",
      "service": "Makeup",
      "date": "2026-05-22",
      "time": "02:00 PM",
      "status": "Pending",
    },
    {
      "id": 3,
      "stylist": "Rafi Ahmed",
      "service": "Beard Trim",
      "date": "2026-05-25",
      "time": "11:00 AM",
      "status": "Cancelled",
    },
  ];

  void cancelAppointment(int id) {
    setState(() {
      final index = appointments.indexWhere((a) => a["id"] == id);
      if (index != -1) {
        appointments[index]["status"] = "Cancelled";
      }
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Appointment Cancelled")));
  }

  Color getStatusColor(String status) {
    switch (status) {
      case "Confirmed":
        return Colors.green;
      case "Pending":
        return Colors.orange;
      case "Cancelled":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Appointments")),
      body: appointments.isEmpty
          ? const Center(child: Text("No appointments found"))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: appointments.length,
              itemBuilder: (context, index) {
                final app = appointments[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          app["stylist"],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(app["service"]),

                        const SizedBox(height: 8),

                        Row(
                          children: [
                            const Icon(Icons.calendar_today, size: 16),
                            const SizedBox(width: 5),
                            Text(app["date"]),
                            const SizedBox(width: 15),
                            const Icon(Icons.access_time, size: 16),
                            const SizedBox(width: 5),
                            Text(app["time"]),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // Status
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: getStatusColor(app["status"]),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            app["status"],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [
                            ElevatedButton(
                              onPressed: app["status"] == "Cancelled"
                                  ? null
                                  : () => cancelAppointment(app["id"]),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                              ),
                              child: const Text("Cancel"),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
