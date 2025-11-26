import 'package:dart_auth_demo/core/widgets/custom_button.dart';
import 'package:dart_auth_demo/core/widgets/custom_text_field.dart';
import 'package:dart_auth_demo/core/widgets/neo_card.dart';
import 'package:dart_auth_demo/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:dart_auth_demo/features/auth/presentation/bloc/auth_event.dart';
import 'package:dart_auth_demo/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onSubmit() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            AuthForgotPasswordRequested(
              email: _emailController.text.trim(),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Padding for keyboard
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      height: MediaQuery.of(context).size.height * 0.85, // Cover 85% of screen
      decoration: const BoxDecoration(
        color: Color(0xFFF7F7F7),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        border: Border(
          top: BorderSide(color: Colors.black, width: 3),
          left: BorderSide(color: Colors.black, width: 3),
          right: BorderSide(color: Colors.black, width: 3),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(24, 24, 24, bottomPadding + 24),
        child: Column(
          children: [
            // Drag Handle
            Center(
              child: Container(
                width: 60,
                height: 6,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Close Button Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'RESET PASSWORD',
                   style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, size: 32, color: Colors.black),
                )
              ],
            ),
            const SizedBox(height: 40),
            BlocConsumer<AuthBloc, AuthState>(
              listener: (context, state) {
                if (state is AuthFailure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text(state.message),
                        backgroundColor: Colors.black),
                  );
                } else if (state is AuthPasswordResetMailSent) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Reset email sent! Check your inbox."),
                      backgroundColor: Colors.black,
                    ),
                  );
                  Navigator.pop(context);
                }
              },
              builder: (context, state) {
                return Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         const Text(
                          'OOPS?\nRESET.',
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
                                const Text(
                                  'Enter your email to receive a link.',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 24),
                                CustomTextField(
                                  hintText: 'EMAIL',
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  validator: (value) =>
                                      value!.isEmpty ? 'Enter email' : null,
                                ),
                                const SizedBox(height: 24),
                                CustomButton(
                                  text: 'SEND LINK',
                                  onPressed: _onSubmit,
                                  isLoading: state is AuthLoading,
                                  color: const Color(0xFFFFC300), // Deep Yellow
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
          ],
        ),
      ),
    );
  }
}