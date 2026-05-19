import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  final IconData? icon;

  const CustomButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58,

      child: ElevatedButton(
        onPressed: onPressed,

        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,

          shadowColor: Colors.transparent,

          elevation: 0,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),

        child: Ink(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFF5DA2), Color(0xFFFF8FB1)],

              begin: Alignment.centerLeft,

              end: Alignment.centerRight,
            ),

            borderRadius: BorderRadius.circular(18),

            boxShadow: [
              BoxShadow(
                color: Colors.pink.withOpacity(0.3),

                blurRadius: 12,

                offset: const Offset(0, 5),
              ),
            ],
          ),

          child: Container(
            alignment: Alignment.center,

            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                // Optional Icon
                if (icon != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),

                    child: Icon(icon, color: Colors.white),
                  ),

                Text(
                  title,

                  style: const TextStyle(
                    fontSize: 18,

                    fontWeight: FontWeight.bold,

                    color: Colors.white,

                    letterSpacing: 1,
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
