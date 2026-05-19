import 'package:flutter/material.dart';
import 'package:glownest_app/Auth/supabase_service.dart';
import 'package:glownest_app/utils/colors.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  final service = SupabaseService();

  List services = [];

  @override
  void initState() {
    super.initState();
    fetchServices();
  }

  Future<void> fetchServices() async {
    final data = await service.getServices();

    setState(() {
      services = data;
    });
  }

  void showServiceDialog({Map<String, dynamic>? existingService}) {
    final nameController = TextEditingController(
      text: existingService?['name'],
    );

    final priceController = TextEditingController(
      text: existingService?['price'],
    );

    final descriptionController = TextEditingController(
      text: existingService?['description'],
    );

    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title: Text(
            existingService == null ? "Add Service" : "Update Service",
          ),

          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: "Service Name"),
                ),

                TextField(
                  controller: priceController,
                  decoration: const InputDecoration(labelText: "Price"),
                ),

                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(labelText: "Description"),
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
                if (existingService == null) {
                  await service.addService(
                    name: nameController.text,
                    price: priceController.text,
                    description: descriptionController.text,
                  );
                } else {
                  await service.updateService(
                    id: existingService['id'],
                    name: nameController.text,
                    price: priceController.text,
                    description: descriptionController.text,
                  );
                }

                Navigator.pop(context);

                fetchServices();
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

      appBar: AppBar(title: const Text("Salon Services")),

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,

        onPressed: () {
          showServiceDialog();
        },

        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: services.isEmpty
          ? const Center(child: Text("No Services Available"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),

              itemCount: services.length,

              itemBuilder: (context, index) {
                final item = services[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 15),

                  padding: const EdgeInsets.all(18),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(25),

                    boxShadow: [
                      BoxShadow(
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
                            item['name'],
                            style: const TextStyle(
                              fontSize: 20,

                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  showServiceDialog(existingService: item);
                                },

                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.blue,
                                ),
                              ),

                              IconButton(
                                onPressed: () async {
                                  await service.deleteService(item['id']);

                                  fetchServices();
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

                      const SizedBox(height: 8),

                      Text(item['description']),

                      const SizedBox(height: 10),

                      Text(
                        "BDT ${item['price']}",

                        style: const TextStyle(
                          fontSize: 18,

                          fontWeight: FontWeight.bold,

                          color: AppColors.primary,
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
