abstract class ConfirmTokenState {}

class ConfirmTokenInitial  extends ConfirmTokenState {}
class ConfirmTokenLoading extends ConfirmTokenState {}
class ConfirmTokenSuccess extends ConfirmTokenState {
  final String message;
  ConfirmTokenSuccess(this.message);
}
class ConfirmTokenFailure extends ConfirmTokenState {
  final String error;
  ConfirmTokenFailure(this.error);
}