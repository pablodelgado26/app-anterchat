import 'package:antera_chat/features/auth/cubit/simple_register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SimpleRegisterCubit extends Cubit<SimpleRegisterState> {
  SimpleRegisterCubit() : super(SimpleRegisterInitial());

  Future<void> register(String name, String email, String password) async {
    emit(SimpleRegisterLoading());

    try {
      final response = await http.post(
        Uri.parse("http://10.0.2.2:8080/api/auth/simple-register"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "email": email,
          "password": password,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded = jsonDecode(response.body);
        final message = decoded is Map && decoded.containsKey("message")
            ? decoded["message"].toString()
            : "Cadastro realizado com sucesso!";
        emit(SimpleRegisterSuccess(message));
      } else {
        final decoded = jsonDecode(response.body);
        final errorMessage = decoded is Map && decoded.containsKey("message")
            ? decoded["message"].toString()
            : "Erro ao cadastrar usuário";
        emit(SimpleRegisterFailure(errorMessage));
      }
    } catch (e) {
      emit(SimpleRegisterFailure("Erro de conexão: ${e.toString()}"));
    }
  }
}
