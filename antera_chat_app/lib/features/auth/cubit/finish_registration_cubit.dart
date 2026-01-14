import 'package:antera_chat/features/auth/cubit/finish_registration_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FinishRegistrationCubit extends Cubit<FinishRegistrationState> {
  FinishRegistrationCubit() : super(FinishRegistrationInitial());
}