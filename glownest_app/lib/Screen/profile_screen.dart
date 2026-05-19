import 'package:flutter/material.dart';
import 'package:glownest_app/Auth/auth_service.dart';
import 'package:glownest_app/Auth/login_screen.dart';
import 'package:glownest_app/Utils/colors.dart';
import 'package:glownest_app/Widgets/custom_button.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final authService = AuthService();

  final user = Supabase.instance.client.auth.currentUser;

  String userName = "User";

  String phone = "";

  void editProfileDialog() {
    final nameController = TextEditingController(text: userName);

    final phoneController = TextEditingController(text: phone);

    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),

          title: const Text("Edit Profile"),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,

                decoration: InputDecoration(
                  labelText: "Full Name",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: phoneController,

                decoration: InputDecoration(
                  labelText: "Phone Number",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ],
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text("Cancel"),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
              ),

              onPressed: () {
                setState(() {
                  userName = nameController.text;

                  phone = phoneController.text;
                });

                Navigator.pop(context);
              },

              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  Future<void> logout() async {
    await authService.logout();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  Widget profileTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),

      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.secondary,

          child: Icon(icon, color: AppColors.primary),
        ),

        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),

        subtitle: Text(subtitle),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [
                const SizedBox(height: 20),

                Container(
                  height: 120,
                  width: 120,

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.gradient1, AppColors.gradient2],
                    ),

                    borderRadius: BorderRadius.circular(60),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.pink.withOpacity(0.3),

                        blurRadius: 20,
                      ),
                    ],
                  ),

                  child: const Icon(
                    Icons.person,
                    color: Colors.white,
                    size: 65,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  userName,

                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  user?.email ?? "No Email",
                  style: const TextStyle(color: Colors.grey, fontSize: 16),
                ),

                const SizedBox(height: 30),

                profileTile(
                  icon: Icons.phone,
                  title: "Phone Number",
                  subtitle: phone.isEmpty ? "+88017XXXXXXX" : phone,
                ),

                profileTile(
                  icon: Icons.email,
                  title: "Email",
                  subtitle: user?.email ?? "No Email",
                ),

                profileTile(
                  icon: Icons.history,
                  title: "Booking History",
                  subtitle: "View previous bookings",
                ),

                const SizedBox(height: 20),

                CustomButton(
                  title: "Edit Profile",

                  icon: Icons.edit,

                  onPressed: editProfileDialog,
                ),

                const SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),

                    onPressed: logout,

                    child: const Text(
                      "Logout",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
