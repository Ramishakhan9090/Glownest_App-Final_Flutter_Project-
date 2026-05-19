import 'package:flutter/material.dart';

class StylistScreen extends StatefulWidget {
  const StylistScreen({super.key});

  @override
  State<StylistScreen> createState() => _StylistScreenState();
}

class _StylistScreenState extends State<StylistScreen> {
  List<Map<String, dynamic>> stylists = [
    {
      "id": 1,
      "name": "Ayesha Rahman",
      "specialty": "Hair Stylist",
      "rating": 4.8,
      "experience": "5 Years",
      "image": "",
    },
    {
      "id": 2,
      "name": "Nusrat Jahan",
      "specialty": "Makeup Artist",
      "rating": 4.6,
      "experience": "3 Years",
      "image": "",
    },
    {
      "id": 3,
      "name": "Rafi Ahmed",
      "specialty": "Hair & Beard",
      "rating": 4.9,
      "experience": "7 Years",
      "image": "",
    },
  ];

  void _bookStylist(Map<String, dynamic> stylist) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirm Booking"),
        content: Text("Book ${stylist['name']} for service?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Booked ${stylist['name']} successfully!"),
                ),
              );
            },
            child: const Text("Confirm"),
          ),
        ],
      ),
    );
  }

  void _deleteStylist(int id) {
    setState(() {
      stylists.removeWhere((stylist) => stylist["id"] == id);
    });
  }

  void _editStylist(Map<String, dynamic> stylist) {
    TextEditingController nameController = TextEditingController(
      text: stylist["name"],
    );
    TextEditingController specialtyController = TextEditingController(
      text: stylist["specialty"],
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Edit Stylist",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Name"),
              ),
              TextField(
                controller: specialtyController,
                decoration: const InputDecoration(labelText: "Specialty"),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    stylist["name"] = nameController.text;
                    stylist["specialty"] = specialtyController.text;
                  });
                  Navigator.pop(context);
                },
                child: const Text("Save"),
              ),
            ],
          ),
        );
      },
    );
  }

  void _addStylist() {
    TextEditingController nameController = TextEditingController();
    TextEditingController specialtyController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Add Stylist",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Name"),
              ),
              TextField(
                controller: specialtyController,
                decoration: const InputDecoration(labelText: "Specialty"),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    stylists.add({
                      "id": stylists.length + 1,
                      "name": nameController.text,
                      "specialty": specialtyController.text,
                      "rating": 4.5,
                      "experience": "New",
                    });
                  });
                  Navigator.pop(context);
                },
                child: const Text("Add"),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Stylists"),
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: _addStylist),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: stylists.length,
        itemBuilder: (context, index) {
          final stylist = stylists[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(stylist["image"]),
                  ),
                  const SizedBox(width: 12),

                  // Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          stylist["name"],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(stylist["specialty"]),
                        Text(
                          "${stylist["experience"]} • ⭐ ${stylist["rating"]}",
                          style: const TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 8),

                        Row(
                          children: [
                            ElevatedButton(
                              onPressed: () => _bookStylist(stylist),
                              child: const Text("Book Now"),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => _editStylist(stylist),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteStylist(stylist["id"]),
                            ),
                          ],
                        ),
                      ],
                    ),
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
