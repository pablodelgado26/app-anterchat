import 'package:antera_chat/core/widgets/circle_nav_button.dart';
import 'package:antera_chat/core/widgets/login_register_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/widgets/custom_input.dart';
import '../../../cubit/login_cubit.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController emailController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();

    return BlocProvider(
      create: (_) => LoginCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocBuilder<LoginCubit, LoginState>(
          builder: (context, state) {
            if (state is LoginLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is LoginFailure) {
              return Center(child: Text("Erro: ${state.error}"));
            }

            if (state is LoginSuccess) {
              return const Center(child: Text("Login realizado!"));
            }

            return Stack(
              children: [
                SafeArea(
                  child: SizedBox.expand(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          LoginRegisterTitle(text: "Login"),
                          CustomInputField(
                            label: "Email",
                            hintText: "Digite seu Email",
                            controller: emailController,
                          ),
                          const SizedBox(height: 42),
                          CustomInputField(
                            label: "Senha",
                            hintText: "Digite sua Senha",
                            controller: passwordController,
                            obscureText: true,
                          ),
                          const SizedBox(height: 42),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 32,
                  bottom: 32,
                  child: CircleNavButton(
                    icon: Icons.login,
                    onTap: () =>
                        context.read<LoginCubit>().login("email", "senha"),
                  ),
                ),
                Positioned(
                  left: 32,
                  bottom: 32,
                  child: CircleNavButton(
                    icon: Icons.arrow_back_rounded,
                    onTap: () => Navigator.pop(context),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
