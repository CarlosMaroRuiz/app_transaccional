import 'package:flutter/material.dart';
import 'package:movil_trans/features/auth/presentation/widgets/link_text_button.dart';
import 'package:movil_trans/features/auth/presentation/widgets/primary_button.dart';
import 'package:provider/provider.dart';
import 'package:movil_trans/core/routes/app_routes.dart';
import 'package:movil_trans/features/auth/presentation/providers/auth_provider.dart';
import 'package:movil_trans/features/auth/presentation/widgets/input_labeled.dart';
import 'package:movil_trans/features/auth/presentation/widgets/title_xl.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();

  Future<void> _handleSignIn() async {
    if (_formKey.currentState?.validate() ?? false) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);

      final success = await authProvider.signIn();

      if (success && mounted) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.main);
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
                  const TitleXl(text: "Examen.io"),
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
                    text: 'Iniciar Sesión',
                    onPressed: _handleSignIn,
                    isLoading: authProvider.status == AuthStatus.loading,
                  ),

                  const SizedBox(height: 16),

                  LinkTextButton(
                    text: '¿No tienes cuenta? Regístrate aquí',
                    onPressed: () {
                      Navigator.of(context).pushNamed(AppRoutes.register);
                    },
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
