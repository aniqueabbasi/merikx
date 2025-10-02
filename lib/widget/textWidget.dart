import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String? labelText;
  final TextEditingController controller;
  final String? hintText;
  final Icon? icon;
  final bool obscureText;

  const CustomTextField({
    Key? key,
    required this.controller,
    this.obscureText = false, 
    this.labelText,
    this.hintText,
    this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText, 
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        prefixIcon: icon ?? const Icon(Icons.person_outline),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}
