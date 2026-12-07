import 'package:flutter/material.dart';

class CategoryTag extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;

  const CategoryTag({
    Key? key,
    required this.text,
    this.backgroundColor = const Color(0xFFEFEFFF), // Light purple default
    this.textColor = const Color(0xFF635BFF),       // Primary purple default
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
