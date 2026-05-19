import 'package:flutter/material.dart';
import 'package:glownest_app/Auth/auth_service.dart';
import 'package:glownest_app/Utils/colors.dart';
import 'package:glownest_app/Widgets/custom_button.dart';
import 'package:glownest_app/Widgets/custom_textfield.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final emailController = TextEditingController();

  final authService = AuthService();

  bool isLoading = false;

  Future<void> resetPassword() async {
    setState(() {
      isLoading = true;
    });

    final error = await authService.resetPassword(emailController.text.trim());

    setState(() {
      isLoading = false;
    });

    if (error == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Password reset email sent")),
      );

      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),

      body: Padding(
        padding: const EdgeInsets.all(25),

        child: Column(
          children: [
            const SizedBox(height: 30),

            const Icon(Icons.lock_reset, size: 90, color: AppColors.primary),

            const SizedBox(height: 20),

            const Text(
              "Forgot Password?",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text(
              "Enter your email to reset password",
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 40),

            CustomTextField(
              controller: emailController,
              hint: "Enter Email",
              icon: Icons.email,
            ),

            const SizedBox(height: 30),

            isLoading
                ? const CircularProgressIndicator()
                : CustomButton(
                    title: "Send Reset Link",
                    icon: Icons.send,
                    onPressed: resetPassword,
                  ),
          ],
        ),
      ),
    );
  }
}
