import 'package:antera_chat/core/widgets/circle_nav_button.dart';
import 'package:antera_chat/core/widgets/custom_input.dart';
import 'package:antera_chat/core/widgets/login_register_title.dart';
import 'package:antera_chat/features/auth/cubit/simple_register_cubit.dart';
import 'package:antera_chat/features/auth/cubit/simple_register_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SimpleRegisterScreen extends StatefulWidget {
  const SimpleRegisterScreen({super.key});

  @override
  State<SimpleRegisterScreen> createState() => _SimpleRegisterScreenState();
}

class _SimpleRegisterScreenState extends State<SimpleRegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool nameIsValid = false;
  bool emailIsValid = false;
  bool passwordIsValid = false;
  bool confirmPasswordIsValid = false;

  void _onNameChanged() {
    final text = nameController.text.trim();
    setState(() => nameIsValid = text.length > 3);
  }

  void _onEmailChanged() {
    final text = emailController.text.trim();
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    setState(() => emailIsValid = emailRegex.hasMatch(text));
  }

  void _onPasswordChanged() {
    final text = passwordController.text.trim();
    setState(() => passwordIsValid = text.length >= 6);
  }

  void _onConfirmPasswordChanged() {
    final password = passwordController.text.trim();
    final confirm = confirmPasswordController.text.trim();
    setState(() => confirmPasswordIsValid = confirm.isNotEmpty && confirm == password);
  }

  bool canRegister() {
    return nameIsValid && emailIsValid && passwordIsValid && confirmPasswordIsValid;
  }

  @override
  void initState() {
    super.initState();
    nameController.addListener(_onNameChanged);
    emailController.addListener(_onEmailChanged);
    passwordController.addListener(_onPasswordChanged);
    confirmPasswordController.addListener(_onConfirmPasswordChanged);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SimpleRegisterCubit(),
      child: BlocConsumer<SimpleRegisterCubit, SimpleRegisterState>(
        listener: (context, state) {
          if (state is SimpleRegisterLoading) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => const Center(child: CircularProgressIndicator()),
            );
          }

          if (state is SimpleRegisterSuccess) {
            Navigator.pop(context); // fecha loading
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.green,
              ),
            );
            // Volta para tela de login
            Navigator.pop(context);
          }

          if (state is SimpleRegisterFailure) {
            Navigator.of(context, rootNavigator: true).pop(); // fecha loading
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Stack(
              children: [
                SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Center(child: LoginRegisterTitle(text: "Cadastro")),
                      const SizedBox(height: 40),
                      CustomInputField(
                        label: "Nome Completo",
                        hintText: "Digite seu nome completo",
                        controller: nameController,
                      ),
                      if (!nameIsValid && nameController.text.isNotEmpty)
                        const Padding(
                          padding: EdgeInsets.only(top: 6, left: 8),
                          child: Text(
                            "Nome deve ter no mínimo 4 caracteres",
                            style: TextStyle(color: Colors.red, fontSize: 12),
                          ),
                        ),
                      const SizedBox(height: 28),
                      CustomInputField(
                        label: "Email",
                        hintText: "Digite seu email",
                        controller: emailController,
                      ),
                      if (!emailIsValid && emailController.text.isNotEmpty)
                        const Padding(
                          padding: EdgeInsets.only(top: 6, left: 8),
                          child: Text(
                            "Email inválido",
                            style: TextStyle(color: Colors.red, fontSize: 12),
                          ),
                        ),
                      const SizedBox(height: 28),
                      CustomInputField(
                        label: "Senha",
                        hintText: "Digite sua senha",
                        controller: passwordController,
                        obscureText: true,
                      ),
                      if (!passwordIsValid && passwordController.text.isNotEmpty)
                        const Padding(
                          padding: EdgeInsets.only(top: 6, left: 8),
                          child: Text(
                            "Senha deve ter no mínimo 6 caracteres",
                            style: TextStyle(color: Colors.red, fontSize: 12),
                          ),
                        ),
                      const SizedBox(height: 28),
                      CustomInputField(
                        label: "Confirmar Senha",
                        hintText: "Digite sua senha novamente",
                        controller: confirmPasswordController,
                        obscureText: true,
                      ),
                      if (!confirmPasswordIsValid && confirmPasswordController.text.isNotEmpty)
                        const Padding(
                          padding: EdgeInsets.only(top: 6, left: 8),
                          child: Text(
                            "As senhas não coincidem",
                            style: TextStyle(color: Colors.red, fontSize: 12),
                          ),
                        ),
                      const SizedBox(height: 80),
                    ],
                  ),
                ),
              ),
              Positioned(
                right: 32,
                bottom: 32,
                child: Opacity(
                  opacity: canRegister() ? 1.0 : 0.5,
                  child: CircleNavButton(
                    icon: Icons.check,
                    onTap: () {
                      if (canRegister()) {
                        context.read<SimpleRegisterCubit>().register(
                              nameController.text.trim(),
                              emailController.text.trim(),
                              passwordController.text.trim(),
                            );
                      }
                    },
                  ),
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
            ),
          );
        },
      ),
    );
  }
}
