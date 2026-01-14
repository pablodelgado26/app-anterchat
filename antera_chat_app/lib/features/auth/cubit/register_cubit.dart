import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:antera_chat/features/auth/cubit/register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterCubit extends Cubit<RegisterState>{
  RegisterCubit() : super(RegisterInitial());

  Timer? _debounce;

  void checkNickname(String nickname) {
    _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 600), () {
      checkIfNicknameExists(nickname);
    });
  }

  Future<void> registerUser(
      String firstName,
      String lastName,
      String phone,
      String email,
      String nickname,
      String password,
      String confirmPassword,
      )
  async {
    final httpClient = HttpClient();

    try {
      final requestBody = {
        "firstName": firstName,
        "lastName": lastName,
        "phone": phone,
        "email": email,
        "nickname": nickname,
        "password": password,
        "confirmPassword": confirmPassword,
      };

      final uri = Uri.parse("http://10.0.2.2:8080/api/auth/register");
      final request = await httpClient.postUrl(uri);
      request.headers.set(HttpHeaders.contentTypeHeader, "application/json");
      request.write(jsonEncode(requestBody));
      final response = await request.close();
      final responseBody = await response.transform(utf8.decoder).join();
      final decoded = jsonDecode(responseBody);
      final message = decoded is Map && decoded.containsKey("message")
          ? decoded["message"].toString()
          : responseBody;

      if (response.statusCode == 200) {
        emit(RegisterSuccess(message));
      } else {
        emit(RegisterFailure("falhou"));
      }
    } catch (e) {
      print("DEBUG: ${e.toString()}");
    }
  }

  Future<void> checkIfNicknameExists(String nickname) async {
    final httpClient = HttpClient();

    try {
      final request = await httpClient.getUrl(Uri.parse("http://10.0.2.2:8080/api/auth/nickname/${nickname}"));
      final response = await request.close();
      final responseBody = await response.transform(utf8.decoder).join();
      final decoded = jsonDecode(responseBody);

      if (response.statusCode == 200) {
        emit(NicknameCheckedSuccess(decoded));
      } else {
        emit(NicknameCheckedFailure("Não foi possível checkar o nickname."));
      }
    } catch (e) {
      print("DEBUG: ${e.toString()}");
    }
  }
}