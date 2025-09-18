// lib/modules/get_started/widgets/primary_button.dart

import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final double height;
  final TextStyle? textStyle;
  final Gradient? gradient;
  final double borderRadius;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.height = 50.0,
    this.textStyle,
    this.gradient,
    this.borderRadius = 10.0,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: gradient ??
              const LinearGradient(
                colors: [Color(0xFF3366FF), Color(0xFF00CCFF)],
              ),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Center(
          child: Text(
            text,
            style: textStyle ??
                TextStyle(
                  fontSize: size.width * 0.045,
                  color: Colors.white,
                  fontFamily: 'poppins-medium',
                ),
          ),
        ),
      ),
    );
  }
}
