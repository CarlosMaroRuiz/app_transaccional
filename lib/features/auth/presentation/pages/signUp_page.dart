import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:movil_trans/features/auth/presentation/providers/auth_provider.dart';
import 'package:movil_trans/features/auth/presentation/widgets/input_labeled.dart';
import 'package:movil_trans/features/auth/presentation/widgets/primary_button.dart';
import 'package:movil_trans/features/auth/presentation/widgets/title_xl.dart';
import 'package:movil_trans/core/routes/app_routes.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();

  Future<void> _handleSignUp() async {
    if (_formKey.currentState?.validate() ?? false) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);

      final success = await authProvider.signUp();

      if (success && mounted) {
      
        Navigator.of(context).pushReplacementNamed(AppRoutes.login);
      }
    }
  }
   
   
  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 50),
                  const TitleXl(text: "Crear Cuenta"),
                  const SizedBox(height: 40),

                  InputLabeled(
                    label: 'Email',
                    hintText: 'email@example.com',
                    isPassword: false,
                    controller: authProvider.emailController,
                  ),

                  InputLabeled(
                    label: 'Password',
                    hintText: 'Password',
                    isPassword: true,
                    controller: authProvider.passwordController,
                  ),

                  if (authProvider.status == AuthStatus.error &&
                      authProvider.errorMessage != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        authProvider.errorMessage!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),

                  const SizedBox(height: 24),

                  PrimaryButton(
                    text: 'Registrarse',
                    onPressed: _handleSignUp,
                    isLoading: authProvider.status == AuthStatus.loading,
                  ),

                  const SizedBox(height: 16),

                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacementNamed(AppRoutes.login);
                    },
                    child: const Text("¿Ya tienes cuenta? Inicia sesión"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
