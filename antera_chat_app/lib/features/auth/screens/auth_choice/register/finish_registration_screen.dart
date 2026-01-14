import 'package:antera_chat/features/auth/cubit/finish_registration_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/finish_registration_cubit.dart';

class FinishRegistrationScreen extends StatefulWidget {
  const FinishRegistrationScreen({super.key});

  @override
  State<FinishRegistrationScreen> createState() => _FinishRegistrationState();
}

class _FinishRegistrationState extends State<FinishRegistrationScreen> {
  bool registrationsIsSuccess = true;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FinishRegistrationCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocListener<FinishRegistrationCubit, FinishRegistrationState>(
          listener: (context, state) {
            if (state is FinishRegistrationSuccess) {
              setState(() => registrationsIsSuccess = true);
            }

            if (state is FinishRegistrationFailure) {
              setState(() => registrationsIsSuccess = false);
            }
          },
          child: BlocBuilder<FinishRegistrationCubit, FinishRegistrationState>(
            builder: (context, state) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      registrationsIsSuccess ? Icons.check_circle : Icons.error,
                      color: registrationsIsSuccess ? Colors.green : Colors.red,
                      size: 100,
                    ),

                    const SizedBox(height: 24),

                    Text(
                      registrationsIsSuccess
                          ? "Cadastro concluído com sucesso!"
                          : "Falha ao concluir cadastro.",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 16),

                    Text(
                      registrationsIsSuccess
                          ? "Agora você já pode acessar sua conta."
                          : "Ocorreu um erro durante o processo.",
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 40),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: registrationsIsSuccess
                            ? Colors.green
                            : Colors.red,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        if (registrationsIsSuccess) {
                          Navigator.of(context).pushReplacementNamed("/login");
                        } else {
                          // Voltar para a tela anterior e avisar que o usuário quer revisar os dados
                          Navigator.pop(context, true);
                        }
                      },
                      child: Text(
                        registrationsIsSuccess
                            ? "Ir para o login"
                            : "Revisar dados",
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
