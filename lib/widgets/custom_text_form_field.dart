import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.labelText,
    required this.onChanged,
    this.keyboardType,
    required this.controller,
    this.focusNode,
  });

  final TextEditingController controller;
  final String labelText;
  final Function(String) onChanged;
  final TextInputType? keyboardType;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      decoration: InputDecoration(labelText: labelText),
      onChanged: onChanged,
      keyboardType: keyboardType,
    );
  }
}
