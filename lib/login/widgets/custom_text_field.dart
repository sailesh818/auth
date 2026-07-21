import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final bool obscureText;
  final VoidCallback? onPressed;
  final bool showPasswordIcon;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    this.obscureText = false,
    this.onPressed,
    this.showPasswordIcon = false,
  });


  @override
  Widget build(BuildContext context) {

    return TextField(

      controller: controller,

      obscureText: obscureText,

      decoration: InputDecoration(

        labelText: label,

        prefixIcon: Icon(icon),


        suffixIcon: showPasswordIcon
        ? IconButton(
            icon: Icon(
              obscureText
              ? Icons.visibility_off
              : Icons.visibility,
            ),

            onPressed: onPressed,
          )
        : null,


        border: const OutlineInputBorder(),
      ),
    );
  }
}