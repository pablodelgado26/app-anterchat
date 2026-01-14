import 'package:flutter/material.dart';
import 'features/auth/screens/auth_choice/auth_choice_screen.dart';
import 'features/auth/screens/auth_choice/login/login_screen.dart';
import 'features/auth/screens/auth_choice/register/finish_registration_screen.dart';

void main() {
  runApp(const AnteraChatApp());
}

class AnteraChatApp extends StatelessWidget {
  const AnteraChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AnteraChat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      initialRoute: "/auth-choice",
      routes: {
        "/auth-choice": (context) => AuthChoiceScreen(),
        "/login": (context) => LoginScreen(),
        "/finish-registration": (context) => FinishRegistrationScreen(),
      },
    );
  }
}
