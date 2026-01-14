import 'package:antera_chat/core/widgets/circle_nav_button.dart';
import 'package:antera_chat/features/auth/screens/auth_choice/login/login_screen.dart';
import 'package:antera_chat/features/auth/screens/auth_choice/register/simple_register_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/auth_choice_cubit.dart';

class AuthChoiceScreen extends StatelessWidget {
  const AuthChoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthChoiceCubit(),
      child: BlocListener<AuthChoiceCubit, AuthChoiceState>(
        listener: (context, state) {
          if (state is AuthChoiceLoginSelected) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
            );
          } else if (state is AuthChoiceRegisterSelected) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SimpleRegisterScreen()),
            );
          }
        },
        child: BlocBuilder<AuthChoiceCubit, AuthChoiceState>(
          builder: (context, state) {
            final cubit = context.read<AuthChoiceCubit>();
            return Scaffold(
              backgroundColor: Colors.white,
              body: SafeArea(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Bem-vindo ao",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                        const Text(
                          "AnteraChat",
                          style: TextStyle(
                            fontSize: 48,
                            fontFamily: 'Sofia',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Image.asset(
                            'assets/images/loginchoice.jpg',
                            width: 300,
                            height: 330,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 40),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 72,
                            vertical: 4,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Login",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              CircleNavButton(
                                icon: Icons.login,
                                onTap: cubit.selectLogin,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 300,
                          child: Divider(height: 40, color: Colors.grey),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 72,
                            vertical: 4,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Registrar",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              CircleNavButton(
                                icon: Icons.person_add,
                                onTap: cubit.selectRegister,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
