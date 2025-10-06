import 'package:flutter/material.dart';

class TitleXl extends StatelessWidget {

  final String text;

  const TitleXl({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
 
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 40, 
        fontWeight: FontWeight.bold, 
        color: Theme.of(context).colorScheme.onSurface, 
      ),
    );
  }
}