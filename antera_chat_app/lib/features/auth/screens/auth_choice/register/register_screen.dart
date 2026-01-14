import 'package:antera_chat/core/widgets/custom_input.dart';
import 'package:antera_chat/core/widgets/login_register_title.dart';
import 'package:antera_chat/features/auth/cubit/register_cubit.dart';
import 'package:antera_chat/features/auth/cubit/register_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/widgets/circle_nav_button.dart';
import 'finish_registration_screen.dart';

class RegisterScreen extends StatefulWidget {
  final String email;
  const RegisterScreen({super.key, required this.email});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController nicknameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();

  bool firstNameIsValid = false;
  bool lastNameIsValid = false;
  bool passwordIsValid = false;
  bool confirmPasswordIsValid = false;
  bool passwordIsWeak = false;
  bool nicknameIsValid = false;
  bool phoneNumberIsValid = false;
  bool nicknameIsUsed = false;

  void _onFirstNameChanged() {
    final text = firstNameController.text.trim();
    setState(() => firstNameIsValid = text.length > 2);
  }

  void _onLastNameChanged() {
    final text = lastNameController.text.trim();
    setState(() => lastNameIsValid = text.length > 2);
  }

  void _onPasswordChanged() {
    final text = passwordController.text.trim();

    setState(() {
      passwordIsValid = text.length > 5;

      // senha fraca se NÃO tiver nenhum caractere especial
      passwordIsWeak = !RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(text);
    });
  }

  void _onConfirmPasswordChanged() {
    final password = passwordController.text.trim();
    final confirm = confirmPasswordController.text.trim();

    setState(
      () => confirmPasswordIsValid = confirm.isNotEmpty && confirm == password,
    );
  }

  void _onNicknameChanged() {
    final text = nicknameController.text.trim();
    setState(() => nicknameIsValid = text.length > 3);
  }

  void _onPhoneNumberChanged() {
    final text = phoneNumberController.text.trim();
    final regexPhone = RegExp(r'^\(?\d{2}\)?\s?\d{4,5}-?\d{4}$');

    setState(() => phoneNumberIsValid = regexPhone.hasMatch(text));
  }

  bool registerDataIsComplete() {
    return firstNameIsValid &&
        lastNameIsValid &&
        passwordIsValid &&
        confirmPasswordIsValid &&
        nicknameIsValid &&
        nicknameIsUsed &&
        phoneNumberIsValid;
  }

  @override
  void initState() {
    super.initState();
    firstNameController.addListener(_onFirstNameChanged);
    lastNameController.addListener(_onLastNameChanged);
    passwordController.addListener(_onPasswordChanged);
    confirmPasswordController.addListener(_onConfirmPasswordChanged);
    nicknameController.addListener(_onNicknameChanged);
    phoneNumberController.addListener(_onPhoneNumberChanged);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RegisterCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocListener<RegisterCubit, RegisterState>(
          listener: (context, state) {
            if (state is RegisterLoading) {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) =>
                    const Center(child: CircularProgressIndicator()),
              );
            }

            if (state is RegisterSuccess) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => FinishRegistrationScreen()),
              );
            }

            if (state is RegisterFailure) {
              Navigator.pop(context); // fecha loading
              Navigator.pushReplacementNamed(
                context,
                "/finish-registration",
                arguments: false,
              );
            }

            if (state is NicknameCheckedSuccess) {
              setState(() {
                nicknameIsUsed = state.nicknameExists;
              });
            }
          },
          child: BlocBuilder<RegisterCubit, RegisterState>(
            builder: (context, state) {
              if (state is RegisterLoading)
                return const Center(child: CircularProgressIndicator());

              return Stack(
                children: [
                  SafeArea(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 36,
                        vertical: 16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(child: LoginRegisterTitle(text: "Cadastro")),
                          const SizedBox(height: 32),
                          CustomInputField(
                            label: "Seu nome",
                            controller: firstNameController,
                          ),
                          if (!firstNameIsValid &&
                              firstNameController.text.isNotEmpty)
                            Center(
                              child: const Padding(
                                padding: EdgeInsets.only(top: 6),
                                child: Text(
                                  "Precisa no mínimo 3 letras",
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ),
                          const SizedBox(height: 32),
                          CustomInputField(
                            label: "Sobrenome",
                            controller: lastNameController,
                          ),
                          if (!lastNameIsValid &&
                              lastNameController.text.isNotEmpty)
                            Center(
                              child: const Padding(
                                padding: EdgeInsets.only(top: 6),
                                child: Text(
                                  "Precisa no mínimo 3 letras",
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ),
                          const SizedBox(height: 32),
                          CustomInputField(
                            label: "Telefone (Celular)",
                            controller: phoneNumberController,
                          ),
                          if (!phoneNumberIsValid &&
                              phoneNumberController.text.isNotEmpty)
                            Center(
                              child: const Padding(
                                padding: EdgeInsets.only(top: 6),
                                child: Text(
                                  "Número de telefone é inválido",
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ),
                          const SizedBox(height: 32),
                          CustomInputField(
                            label: "Nickname",
                            controller: nicknameController,
                            onChanged: (nickname) =>
                                nicknameController.text.isNotEmpty
                                ? context.read<RegisterCubit>().checkNickname(
                                    nickname,
                                  )
                                : null,
                          ),
                          if (!nicknameIsValid &&
                              nicknameController.text.isNotEmpty)
                            Center(
                              child: const Padding(
                                padding: EdgeInsets.only(top: 6),
                                child: Text(
                                  "Precisa no mínimo 3 letras",
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ),
                          if (nicknameIsUsed)
                            Center(
                              child: const Padding(
                                padding: EdgeInsets.only(top: 6),
                                child: Text(
                                  "Nickname em uso, tente outro",
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ),
                          const SizedBox(height: 32),

                          CustomInputField(
                            label: "Sua senha",
                            controller: passwordController,
                            obscureText: true,
                          ),
                          if (!passwordIsValid &&
                              passwordController.text.isNotEmpty)
                            Center(
                              child: const Padding(
                                padding: EdgeInsets.only(top: 6),
                                child: Text(
                                  "Precisa no mínimo 5 caractéres",
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ),
                          const SizedBox(height: 32),

                          CustomInputField(
                            label: "Confirme a senha",
                            controller: confirmPasswordController,
                            obscureText: true,
                          ),
                          if (!confirmPasswordIsValid &&
                              confirmPasswordController.text.isNotEmpty)
                            Center(
                              child: const Padding(
                                padding: EdgeInsets.only(top: 6),
                                child: Text(
                                  "Precisa ser igual a sua senha",
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ),
                          const SizedBox(height: 48),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CircleNavButton(
                                icon: Icons.arrow_back_rounded,
                                onTap: () => Navigator.pop(context),
                              ),
                              CircleNavButton(
                                disabled: !registerDataIsComplete(),
                                icon: Icons.arrow_forward_rounded,
                                onTap: () {
                                  context.read<RegisterCubit>().registerUser(
                                    firstNameController.text.trim(),
                                    lastNameController.text.trim(),
                                    phoneNumberController.text.trim(),
                                    widget.email,
                                    nicknameController.text.trim(),
                                    passwordController.text.trim(),
                                    confirmPasswordController.text.trim(),
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
