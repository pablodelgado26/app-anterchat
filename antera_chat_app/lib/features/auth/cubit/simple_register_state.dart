abstract class SimpleRegisterState {}

class SimpleRegisterInitial extends SimpleRegisterState {}

class SimpleRegisterLoading extends SimpleRegisterState {}

class SimpleRegisterSuccess extends SimpleRegisterState {
  final String message;
  SimpleRegisterSuccess(this.message);
}

class SimpleRegisterFailure extends SimpleRegisterState {
  final String error;
  SimpleRegisterFailure(this.error);
}
