import 'package:antera_chat/core/widgets/circle_nav_button.dart';
import 'package:antera_chat/features/auth/cubit/confirm_token_cubit.dart';
import 'package:antera_chat/features/auth/cubit/confirm_token_state.dart';
import 'package:antera_chat/features/auth/screens/auth_choice/register/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/widgets/custom_token_input.dart';
import '../../../../../core/widgets/login_register_title.dart';

class ConfirmTokenScreen extends StatefulWidget {
  final String email;
  const ConfirmTokenScreen({super.key, required this.email});

  @override
  State<ConfirmTokenScreen> createState() => _ConfirmTokenScreenState();
}

class _ConfirmTokenScreenState extends State<ConfirmTokenScreen>  {
  final TextEditingController tokenController = TextEditingController();
  bool tokenIsValid = false;
  String errorMessage = "";
  bool hasErrorMessage = false;

  @override
  void initState() {
    super.initState();
    tokenController.addListener(_onTokenChanged);
  }

  void _onTokenChanged() {
    final text = tokenController.text.trim();
    setState(() => tokenIsValid = text.length == 6);
    errorMessage = "";
    hasErrorMessage = false;
  }

  @override
  void dispose() {
    tokenController.removeListener(_onTokenChanged);
    tokenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ConfirmTokenCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocListener<ConfirmTokenCubit, ConfirmTokenState>(
          listener: (context, state) {
            if (state is ConfirmTokenLoading) {
              // TODO: implementar um loading
            }

            if (state is ConfirmTokenSuccess) {
              errorMessage = "";
              hasErrorMessage = false;
              Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterScreen(email: widget.email)));
            }

            if (state is ConfirmTokenFailure) {
              // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error)));
              errorMessage = state.error;
              hasErrorMessage = true;
            }
          },
          child: BlocBuilder<ConfirmTokenCubit, ConfirmTokenState>(
            builder: (context, state) {
              if (state is ConfirmTokenLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              return Stack(
                children: [
                  SafeArea(child: SizedBox.expand(
                    child: Padding(padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                         children: [
                           LoginRegisterTitle(text: "Informe o token\nde confirmação"),
                           const SizedBox(height: 32),
                           CustomTokenInputField(
                             label: "Token enviado para o seu e-mail",
                             controller: tokenController,
                           ),
                           const SizedBox(height: 12),
                           if (hasErrorMessage && errorMessage.isNotEmpty)
                             Text(
                               errorMessage,
                               style: TextStyle(
                                 color: Colors.red,
                               ),
                             ),
                           const SizedBox(height: 12),
                           if (!tokenIsValid && tokenController.text.isNotEmpty)
                             Text(
                               "Código Inválido, necessário 6 dígitos",
                               style: TextStyle(color: Colors.red),
                             ),
                         ],
                      ),
                    ),
                  ),),
                  Positioned(
                    left: 32,
                    bottom: 32,
                    child: CircleNavButton(icon: Icons.arrow_back_rounded, onTap: () => Navigator.pop(context)),
                  ),
                  Positioned(
                    right: 32,
                    bottom: 32,
                    child: CircleNavButton(
                      disabled: !tokenIsValid,
                      icon: Icons.arrow_forward_rounded,
                      onTap: () {
                        context.read<ConfirmTokenCubit>().confirmToken(
                          widget.email,
                          tokenController.text.trim(),
                        );
                      },
                    ),
                  )
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
