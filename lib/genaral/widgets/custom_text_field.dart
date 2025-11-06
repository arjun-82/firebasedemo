import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.controller,
    required this.hintText,
    required this.labelText,
    this.minLine = 1,
    this.validator,
    this.keyboardType
  });
  final TextEditingController? controller;
  final String hintText, labelText;
  final int minLine;
  final String? Function(String?)?  validator;
  final TextInputType? keyboardType;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      maxLines: minLine,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        fillColor: Colors.white,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),

        hintText: hintText,
        labelText: labelText,
      ),
    );
  }
}
