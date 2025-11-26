import 'package:dart_auth_demo/core/widgets/custom_button.dart';
import 'package:dart_auth_demo/core/widgets/neo_card.dart';
import 'package:dart_auth_demo/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:dart_auth_demo/features/auth/presentation/bloc/auth_event.dart';
import 'package:dart_auth_demo/features/auth/presentation/bloc/auth_state.dart';
import 'package:dart_auth_demo/features/auth/presentation/pages/login_page.dart';
import 'package:dart_auth_demo/firebase_options.dart';
import 'package:dart_auth_demo/init_dependencies.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await initDependencies();
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider(
        create: (_) => serviceLocator<AuthBloc>()..add(AuthCheckStatus()),
      ),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dart Auth Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF7F7F7), // Light Grayish White
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        useMaterial3: true,
        fontFamily: GoogleFonts.spaceGrotesk().fontFamily, // Using a brutalist-friendly font if available, or just bold system
        textTheme: GoogleFonts.spaceGroteskTextTheme(),
      ),
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthLoading) {
          return const Scaffold(
            body: Center(
                child: CircularProgressIndicator(
              color: Colors.black,
              strokeWidth: 4,
            )),
          );
        }
        if (state is AuthAuthenticated) {
          return const HomePage();
        }
        return const LoginPage();
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'DASHBOARD',
          style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: PreferredSize(
            preferredSize: const Size.fromHeight(4.0),
            child: Container(
              color: Colors.black,
              height: 4.0,
            )),
        actions: [
          IconButton(
            onPressed: () {
              context.read<AuthBloc>().add(AuthLogoutRequested());
            },
            icon: const Icon(Icons.logout, color: Colors.black),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            NeoCard(
              child: Column(
                children: [
                  const Text(
                    'WELCOME BACK.',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "You are essentially authenticated.",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 30),
                  CustomButton(
                    text: 'DELETE ACCOUNT',
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          backgroundColor: Colors.white,
                          shape: const RoundedRectangleBorder(
                              side: BorderSide(color: Colors.black, width: 3),
                              borderRadius: BorderRadius.zero),
                          title: const Text("DELETE ACCOUNT?",
                              style: TextStyle(fontWeight: FontWeight.w900)),
                          content: const Text(
                              "This action is irreversible. Are you sure?",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          actions: [
                            TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("CANCEL",
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold))),
                            TextButton(
                                onPressed: () {
                                  context
                                      .read<AuthBloc>()
                                      .add(AuthDeleteAccountRequested());
                                  Navigator.pop(context);
                                },
                                child: const Text("DELETE",
                                    style: TextStyle(
                                        color: Colors.red,
                                        fontWeight: FontWeight.w900))),
                          ],
                        ),
                      );
                    },
                    color: const Color(0xFFFF9F1C), // Bright Orange
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}