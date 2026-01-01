import 'package:flutter/material.dart';
class AppField extends StatelessWidget {
  const AppField({
    super.key,
    this.obsecureText=false,
    required this.endIcon,
    required this.hintText,
  });

  final bool obsecureText;
  final Widget endIcon;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obsecureText,
      decoration: InputDecoration(
          suffixIcon: endIcon,
          filled: true,
          fillColor: Color(0xFFF3F3F3),
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.transparent)
          ),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFFFF5E00),
                width: 2,
              )
          ),
          hintText: hintText
      ),
    );
  }
}