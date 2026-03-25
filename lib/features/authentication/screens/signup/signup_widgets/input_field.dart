import 'package:flutter/material.dart';
import 'package:getx_ecommerce_app/utils/constant/colors.dart';

class ReuseInputField extends StatelessWidget {
  final Icon icondata;
  final String hintText;
  final TextEditingController controller;
  final String? validatorText;
  final bool obscureText;
  final TextInputType keyboardType;

  const ReuseInputField({
    super.key,
    required this.icondata,
    required this.hintText,
    required this.controller,
    this.validatorText,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        prefixIcon: icondata,
        hintText: hintText,
        contentPadding: const EdgeInsets.all(15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: MyColors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: MyColors.darkGrey, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: MyColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
      ),
      validator: (value) {
        // Check if field is empty
        if (value == null || value.isEmpty) {
          return 'Please enter $hintText';
        }

        // Email validation
        if (hintText.toLowerCase() == 'email') {
          if (!value.contains('@') || !value.contains('.')) {
            return 'Please enter a valid email address';
          }
        }

        // Phone validation
        if (hintText.toLowerCase() == 'phone') {
          if (value.length < 10) {
            return 'Please enter a valid phone number';
          }
        }

        // Password validation
        if (hintText.toLowerCase() == 'password') {
          if (value.length < 6) {
            return 'Password must be at least 6 characters';
          }
        }

        // Return null if validation passes (no error)
        return null;
      },
    );
  }
}
