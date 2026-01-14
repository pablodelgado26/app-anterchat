
import 'dart:convert';
import 'dart:io';

import 'package:antera_chat/features/auth/cubit/confirm_token_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConfirmTokenCubit extends Cubit<ConfirmTokenState>{
  ConfirmTokenCubit() : super(ConfirmTokenInitial());
  Future<void> confirmToken(String email, String token) async {
    final httpClient = HttpClient();

    try {
      final requestBody = {
        "email": email,
        "token": token,
      };

      final uri = Uri.parse("http://10.0.2.2:8080/api/auth/verify-token");
      final request = await httpClient.postUrl(uri);

      request.headers.set(HttpHeaders.contentTypeHeader, "application/json");
      request.write(jsonEncode(requestBody));

      final response = await request.close();
      final responseBody = await response.transform(utf8.decoder).join();

      if (response.statusCode == 200) {
        try {
          final decoded = jsonDecode(responseBody);
          final message = decoded is Map && decoded.containsKey("message")
            ? decoded["message"].toString()
            : responseBody;

          emit(ConfirmTokenSuccess(message));
        } catch (_) {
          emit(ConfirmTokenSuccess(responseBody));
        }
      } else {
        String errorMessage = "Erro ${response.statusCode}: $responseBody";

        try {
          final decoded = jsonDecode(responseBody);
          if (decoded is Map && decoded.containsKey('error')) {
            errorMessage = decoded['error'].toString();
          } else if (decoded is Map && decoded.containsKey('message')) {
            errorMessage = decoded['message'].toString();
          }
        } catch (_) {
          // mantém errorMessage padrão
        }
        emit(ConfirmTokenFailure(errorMessage));
      }
    } catch (e) {
      emit(ConfirmTokenFailure(e.toString()));
    } finally {
      httpClient.close();
    }
  }
}