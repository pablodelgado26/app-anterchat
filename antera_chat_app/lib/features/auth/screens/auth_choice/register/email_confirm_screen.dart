  import 'package:antera_chat/core/widgets/login_register_title.dart';
  import 'package:antera_chat/features/auth/screens/auth_choice/register/confirm_token_screen.dart';
  import 'package:flutter/material.dart';
  import 'package:flutter_bloc/flutter_bloc.dart';

  import '../../../../../core/widgets/circle_nav_button.dart';
  import '../../../../../core/widgets/custom_input.dart';
  import '../../../cubit/email_confirm_cubit.dart';

  class EmailConfirmScreen extends StatefulWidget {
    const EmailConfirmScreen({super.key});

    @override
    State<EmailConfirmScreen> createState() => _EmailConfirmScreenState();
  }

  class _EmailConfirmScreenState extends State<EmailConfirmScreen> {
    final TextEditingController emailController = TextEditingController();
    final TextEditingController emailConfirmController = TextEditingController();
    bool emailExists = false;

    bool emailsIguais = true;

    @override
    void initState() {
      super.initState();

      emailController.addListener(_validarEmails);
      emailConfirmController.addListener(_validarEmails);
    }

    void _validarEmails() {
      setState(() {
        emailsIguais = emailController.text == emailConfirmController.text;
      });
    }

    @override
    Widget build(BuildContext context) {
      return BlocProvider(
        create: (_) => EmailConfirmCubit(),
        child: Builder(
          builder: (context) {
            return Scaffold(
              backgroundColor: Colors.white,
              body: BlocListener<EmailConfirmCubit, SendConfirmTokenState>(
                listener: (context, state) {
                  if (state is EmailConfirmSuccess) {
                    Navigator.push(context, MaterialPageRoute(builder: (_) =>
                        ConfirmTokenScreen(email: emailController.text)));
                  }

                  if (state is EmailConfirmFailure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.error)),
                    );
                  }

                  if (state is EmailConfirmChecked) {
                    setState(() => emailExists = state.emailExists);
                  }
                },
                child: BlocBuilder<EmailConfirmCubit, SendConfirmTokenState>(
                  builder: (context, state) {
                    if (state is EmailConfirmLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    return Stack(
                      children: [
                        SafeArea(
                          child: SizedBox.expand(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  LoginRegisterTitle(text: "Confirme seu e-mail"),
                                  CustomInputField(
                                    label: "Email",
                                    hintText: "Digite seu Email",
                                    controller: emailController,
                                    onChanged: (email) => email.isNotEmpty ? context.read<EmailConfirmCubit>().checkEmail(email) : null,
                                  ),
                                  if (emailExists)
                                    const Padding(
                                      padding: EdgeInsets.only(top: 12),
                                      child: Text(
                                        "E-mail já em uso, tente outro.",
                                        style: TextStyle(color: Colors.red),
                                      ),
                                    ),
                                  const SizedBox(height: 42),
                                  CustomInputField(
                                    label: "Confirmar Email",
                                    hintText: "Confirme seu Email",
                                    controller: emailConfirmController,
                                  ),

                                  if (!emailsIguais &&
                                      emailConfirmController.text != "")
                                    const Padding(
                                      padding: EdgeInsets.only(top: 12),
                                      child: Text(
                                        "Os emails não coincidem",
                                        style: TextStyle(color: Colors.red),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        Positioned(
                          right: 32,
                          bottom: 32,
                          child: CircleNavButton(
                            icon: Icons.arrow_forward_rounded,
                            disabled: !emailsIguais || emailExists,
                            onTap: () {
                              if (!emailsIguais) return;
                              context.read<EmailConfirmCubit>().confirmEmail(
                                emailController.text,
                              );
                            },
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
          },
          ),
        );
    }
  }
