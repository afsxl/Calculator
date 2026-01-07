import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onPressed;
  final double width;
  final double height;
  final double fontSize;

  const CalculatorButton({
    super.key,
    required this.text,
    this.icon,
    required this.backgroundColor,
    required this.textColor,
    required this.onPressed,
    this.width = 75,
    this.height = 75,
    this.fontSize = 25,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(width), // Makes it pill-shaped or circular
      ),
      child: icon != null
          ? IconButton(
              onPressed: onPressed,
              icon: Icon(icon, color: textColor, size: fontSize),
            )
          : TextButton(
              onPressed: onPressed,
              child: Text(
                text,
                style: TextStyle(
                  color: textColor,
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
    );
  }
}
