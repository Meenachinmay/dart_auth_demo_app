import 'package:dart_auth_demo/core/widgets/custom_button.dart';
import 'package:dart_auth_demo/core/widgets/custom_text_field.dart';
import 'package:dart_auth_demo/core/widgets/neo_card.dart';
import 'package:dart_auth_demo/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:dart_auth_demo/features/auth/presentation/bloc/auth_event.dart';
import 'package:dart_auth_demo/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSignup() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            AuthSignupRequested(
              email: _emailController.text.trim(),
              password: _passwordController.text.trim(),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black, size: 32),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.black,
                  ),
                );
              } else if (state is AuthAuthenticated) {
                Navigator.pop(context);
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
                        'JOIN\nUS.',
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
                                text: 'SIGN UP',
                                onPressed: _onSignup,
                                isLoading: state is AuthLoading,
                                color: const Color(0xFF57CC99), // Darker Green
                              ),
                            ],
                          ),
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