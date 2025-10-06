import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  final double width;
  final double? height;
  final double fontSize;
  final EdgeInsetsGeometry padding;
  
  const PrimaryButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.width = 320,
    this.height,
    this.fontSize = 16,
    this.padding = const EdgeInsets.symmetric(vertical: 16),
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                padding: padding,
              ),
              child: Text(
                text,
                style: TextStyle(fontSize: fontSize),
              ),
            ),
    );
  }
}