import 'package:flowerly_app_elevate/features/auth/presentation/register/cubit/register_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super( RegisterState());
}
