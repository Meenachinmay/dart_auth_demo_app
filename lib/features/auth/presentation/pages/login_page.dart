import 'package:dart_auth_demo/core/widgets/custom_button.dart';
import 'package:dart_auth_demo/core/widgets/custom_text_field.dart';
import 'package:dart_auth_demo/core/widgets/neo_card.dart';
import 'package:dart_auth_demo/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:dart_auth_demo/features/auth/presentation/bloc/auth_event.dart';
import 'package:dart_auth_demo/features/auth/presentation/bloc/auth_state.dart';
import 'package:dart_auth_demo/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:dart_auth_demo/features/auth/presentation/pages/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            AuthLoginRequested(
              email: _emailController.text.trim(),
              password: _passwordController.text.trim(),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      state.message,
                      style: const TextStyle(color: Colors.white),
                    ),
                    backgroundColor: Colors.black,
                  ),
                );
              }
            },
            builder: (context, state) {
              return Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'HELLO\nTHERE.',
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.w900,
                          height: 0.9,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 40),
                      NeoCard(
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              CustomTextField(
                                hintText: 'EMAIL',
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) =>
                                    value!.isEmpty ? 'Enter email' : null,
                              ),
                              const SizedBox(height: 16),
                              CustomTextField(
                                hintText: 'PASSWORD',
                                controller: _passwordController,
                                isObscure: true,
                                validator: (value) => value!.length < 6
                                    ? 'Password too short'
                                    : null,
                              ),
                              const SizedBox(height: 24),
                              CustomButton(
                                text: 'LOGIN',
                                onPressed: _onLogin,
                                isLoading: state is AuthLoading,
                                color: const Color(0xFF80ED99), // Neo Green
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              useSafeArea: true,
                              backgroundColor: Colors.transparent,
                              builder: (context) => const ForgotPasswordPage(),
                            );
                          },
                          child: const Text(
                            'FORGOT PASSWORD?',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w900,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      Center(
                        child: Column(
                          children: [
                            const Text(
                              "NO ACCOUNT?",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const SignupPage(),
                                  ),
                                );
                              },
                              child: const Text(
                                'CREATE ONE',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 18,
                                  decoration: TextDecoration.underline,
                                  decorationThickness: 2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}