import 'package:flutter/material.dart';

class LinkTextButton extends StatelessWidget {
  final String text;
  
  /// La acción que se ejecutará al presionar el botón.
  final VoidCallback onPressed;
  
  /// El color del texto. Si es nulo, se usará el color primario del tema.
  final Color? textColor;
  
  /// El tamaño del texto.
  final double fontSize;
  
  /// La alineación del texto.
  final TextAlign textAlign;
  
  /// El espaciado vertical y horizontal.
  final EdgeInsetsGeometry padding;
  
  /// Constructor del componente LinkTextButton.
  const LinkTextButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.textColor,
    this.fontSize = 14.0,
    this.textAlign = TextAlign.center,
    this.padding = const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          minimumSize: Size.zero, 
          tapTargetSize: MaterialTapTargetSize.shrinkWrap, 
        ),
        child: Text(
          text,
          style: TextStyle(
            color: textColor ?? Theme.of(context).colorScheme.primary,
            fontSize: fontSize,
            fontWeight: FontWeight.w500, 
          ),
          textAlign: textAlign,
        ),
      ),
    );
  }
}