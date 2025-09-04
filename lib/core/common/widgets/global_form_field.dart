import 'package:flutter/material.dart';

class GlobalFormField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final bool isObscureText;
  final bool readOnly;
  final bool multiline;
  const GlobalFormField(
      {super.key,
      required this.hintText,
      required this.controller,
      this.isObscureText = false,
      this.readOnly = false,
      this.multiline = false});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: multiline ? TextInputType.multiline : TextInputType.text,
      maxLines: multiline ? 10 : 1,
      readOnly: readOnly,
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
      ),
      validator: (value) {
        if (value!.isEmpty) {
          return "$hintText is missing!";
        }
        return null;
      },
      obscureText: isObscureText,
    );
  }
}
