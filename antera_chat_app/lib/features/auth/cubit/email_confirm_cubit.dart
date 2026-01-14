import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';

part 'email_confirm_state.dart';

class EmailConfirmCubit extends Cubit<SendConfirmTokenState> {
  EmailConfirmCubit() : super(EmailConfirmInitial());
  Timer? _debounce;

  void checkEmail(String email) {
    // Cancela a última chamada
    _debounce?.cancel();

    // Aguarda 600ms sem digitar
    _debounce = Timer(const Duration(milliseconds: 600), () {
      checkEmailExists(email);
    });
  }

  Future<void> confirmEmail(String email) async {
    emit(EmailConfirmLoading());

    try {
      final httpClient = HttpClient();
      final request = await httpClient.postUrl(
        Uri.parse("http://10.0.2.2:8080/api/auth/request-token"),
      );

      request.headers.set(HttpHeaders.contentTypeHeader, "application/json");
      request.write(jsonEncode({"email": email}));

      final response = await request.close();
      final body = await response.transform(utf8.decoder).join();

      if (response.statusCode == 200) {
        emit(EmailConfirmSuccess());
      } else {
        emit(EmailConfirmFailure(body));
      }

      httpClient.close();
    } catch (e) {
      emit(EmailConfirmFailure(e.toString()));
    }
  }

  Future<void> checkEmailExists(String email) async {
    try {
      final httpClient = HttpClient();
      final request = await httpClient.getUrl(
        Uri.parse("http://10.0.2.2:8080/api/auth/email/$email")
      );

      final response = await request.close();
      final body = await response.transform(utf8.decoder).join();

      if (response.statusCode == 200) {
        final decoded = jsonDecode(body);
        emit(EmailConfirmChecked(decoded));
      } else {
        emit(EmailConfirmFailure(body));
      }
    } catch(e) {
      print("DEBUG: ${e.toString()}");
    }
  }
}
