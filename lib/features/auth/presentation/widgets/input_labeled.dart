import 'package:flutter/material.dart';

/// Un componente reutilizable que combina una etiqueta (Label)
/// y un campo de texto (Input).
class InputLabeled extends StatelessWidget {
  /// El texto de la etiqueta que se mostrará encima del campo de texto.
  final String label;

  /// Texto de sugerencia que se muestra dentro del campo.
  final String hintText;

  /// Si es true, oculta el texto introducido (para contraseñas).
  final bool isPassword;

  /// Función que se llama cuando el valor del campo cambia.
  final ValueChanged<String>? onChanged;

  /// Controlador para gestionar el estado del campo de texto.
  final TextEditingController? controller;

  const InputLabeled({
    super.key,
    required this.label,
    required this.hintText,
    this.isPassword = false,
    this.onChanged,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    // Obtenemos los colores del tema actual para mantener consistencia
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    
    // 1. Centramos el contenido y limitamos el ancho máximo
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 320.0, // Ancho ajustado para dispositivos móviles
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Etiqueta (Label) con estilo mejorado
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0, left: 2.0),
              child: Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w600, // Semibold en lugar de bold para un look más moderno
                  fontSize: 15,                // Tamaño ligeramente más pequeño
                  color: colorScheme.primary,  // Usar el color primario para la etiqueta
                  letterSpacing: 0.2,          // Ligero espaciado de letras para mejor legibilidad
                ),
              ),
            ),
            
            // 2. Campo de Texto (Input) con estilo mejorado
            TextFormField(
              controller: controller,
              onChanged: onChanged,
              obscureText: isPassword,
              keyboardType: isPassword
                  ? TextInputType.text
                  : TextInputType.emailAddress,
              style: TextStyle(
                fontSize: 15,                  // Tamaño de texto consistente
                color: colorScheme.onSurface,  // Color de texto del tema
              ),
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: TextStyle(
                  color: colorScheme.onSurface.withOpacity(0.6), // Texto de pista más suave
                  fontSize: 14,
                ),
                // Padding ajustado para mejor densidad
                contentPadding: const EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
                
                // Borde normal
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0), // Bordes más redondeados
                  borderSide: BorderSide(
                    color: colorScheme.outline.withOpacity(0.5),
                    width: 1.0,
                  ),
                ),
                
                // Borde cuando está enfocado
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                  borderSide: BorderSide(
                    color: colorScheme.primary,
                    width: 1.8,
                  ),
                ),
                
                // Borde habilitado pero no enfocado
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                  borderSide: BorderSide(
                    color: colorScheme.outline.withOpacity(0.3), // Borde más sutil
                    width: 1.0,
                  ),
                ),
                
                // Color de fondo más sutil
                fillColor: colorScheme.surface.withOpacity(0.9),
                filled: true,
                
                // Sombra sutil para darle profundidad
                isDense: true,
                errorStyle: TextStyle(
                  fontSize: 12,
                  color: colorScheme.error,
                ),
              ),
            ),
            const SizedBox(height: 16), // Espacio entre campos ligeramente reducido
          ],
        ),
      ),
    );
  }
}