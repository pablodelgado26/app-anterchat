abstract class RegisterState {}

class RegisterInitial extends RegisterState {}
class RegisterSuccess extends RegisterState {
  final String message;
  RegisterSuccess(this.message);
}
class RegisterFailure extends RegisterState {
  final String message;
  RegisterFailure(this.message);
}
class RegisterLoading extends RegisterState {}
class NicknameCheckedSuccess extends RegisterState {
  final bool nicknameExists;
  NicknameCheckedSuccess(this.nicknameExists);
}
class NicknameCheckedFailure extends RegisterState {
  final String message;
  NicknameCheckedFailure(this.message);
}