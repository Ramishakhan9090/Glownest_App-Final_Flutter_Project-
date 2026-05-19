import 'package:flutter/material.dart';
import 'package:glownest_app/Auth/supabase_service.dart';
import 'package:glownest_app/utils/colors.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final service = SupabaseService();

  List appointments = [];

  @override
  void initState() {
    super.initState();
    fetchAppointments();
  }

  Future<void> fetchAppointments() async {
    final data = await service.getAppointments();

    setState(() {
      appointments = data;
    });
  }

  void bookingDialog({Map<String, dynamic>? existingBooking}) {
    final serviceController = TextEditingController(
      text: existingBooking?['service_name'],
    );

    final stylistController = TextEditingController(
      text: existingBooking?['stylist_name'],
    );

    final dateController = TextEditingController(
      text: existingBooking?['booking_date'],
    );

    final timeController = TextEditingController(
      text: existingBooking?['booking_time'],
    );

    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),

          title: Text(
            existingBooking == null ? "Book Appointment" : "Update Booking",
          ),

          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: serviceController,
                  decoration: const InputDecoration(labelText: "Service Name"),
                ),

                TextField(
                  controller: stylistController,
                  decoration: const InputDecoration(labelText: "Stylist Name"),
                ),

                TextField(
                  controller: dateController,
                  decoration: const InputDecoration(labelText: "Date"),
                ),

                TextField(
                  controller: timeController,
                  decoration: const InputDecoration(labelText: "Time"),
                ),
              ],
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () async {
                if (existingBooking == null) {
                  // CREATE
                  await service.addAppointment(
                    serviceName: serviceController.text,
                    stylistName: stylistController.text,
                    bookingDate: dateController.text,
                    bookingTime: timeController.text,
                  );
                } else {
                  await service.updateAppointment(
                    id: existingBooking['id'],

                    serviceName: serviceController.text,

                    stylistName: stylistController.text,

                    bookingDate: dateController.text,

                    bookingTime: timeController.text,
                  );
                }

                Navigator.pop(context);

                fetchAppointments();
              },

              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(title: const Text("Appointments")),

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,

        onPressed: () {
          bookingDialog();
        },

        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: appointments.isEmpty
          ? const Center(child: Text("No Appointment Yet"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),

              itemCount: appointments.length,

              itemBuilder: (context, index) {
                final item = appointments[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 15),

                  padding: const EdgeInsets.all(18),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(25),

                    boxShadow: [
                      BoxShadow(
                        // ignore: deprecated_member_use
                        color: Colors.black.withOpacity(0.05),

                        blurRadius: 10,
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Text(
                            item['service_name'],

                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  bookingDialog(existingBooking: item);
                                },

                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.blue,
                                ),
                              ),

                              IconButton(
                                onPressed: () async {
                                  await service.deleteAppointment(item['id']);

                                  fetchAppointments();
                                },

                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Text("Stylist: ${item['stylist_name']}"),

                      Text("Date: ${item['booking_date']}"),

                      Text("Time: ${item['booking_time']}"),

                      const SizedBox(height: 10),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),

                        decoration: BoxDecoration(
                          color: AppColors.secondary,

                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Text(
                          item['status'],
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
