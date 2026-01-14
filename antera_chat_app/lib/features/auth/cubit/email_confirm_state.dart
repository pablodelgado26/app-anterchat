part of 'email_confirm_cubit.dart';

abstract class SendConfirmTokenState {}

class EmailConfirmInitial extends SendConfirmTokenState {}

class EmailConfirmLoading extends SendConfirmTokenState {}

class EmailConfirmSuccess extends SendConfirmTokenState {}

class EmailConfirmFailure extends SendConfirmTokenState {
  final String error;
  EmailConfirmFailure(this.error);
}

class EmailConfirmChecked extends SendConfirmTokenState {
  final bool emailExists;
  EmailConfirmChecked(this.emailExists);
}