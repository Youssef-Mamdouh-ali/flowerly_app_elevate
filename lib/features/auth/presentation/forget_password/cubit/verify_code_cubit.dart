import 'package:flowerly_app_elevate/features/auth/presentation/forget_password/cubit/verify_code_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class VerifyCodeCubit extends Cubit<VerifyCodeState> {
  VerifyCodeCubit() : super( VerifyCodeState());
}
