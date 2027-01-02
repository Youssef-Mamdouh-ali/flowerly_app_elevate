// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/auth/data/api/auth_api_client.dart' as _i541;
import '../../features/auth/data/data_sources/remote/auth_remote_data_source.dart'
    as _i432;
import '../../features/auth/data/data_sources/remote/auth_remote_data_source_impl.dart'
    as _i299;
import '../../features/auth/data/repo_impl/auth_repo_impl.dart' as _i279;
import '../../features/auth/domain/repo/auth_repo.dart' as _i170;
import '../../features/auth/presentation/forget_password/cubit/forget_password_cubit.dart'
    as _i995;
import '../../features/auth/presentation/forget_password/cubit/reset_password_cubit.dart'
    as _i952;
import '../../features/auth/presentation/forget_password/cubit/verify_code_cubit.dart'
    as _i970;
import '../../features/auth/presentation/login/cubit/login_cubit.dart' as _i179;
import '../../features/auth/presentation/register/cubit/register_cubit.dart'
    as _i404;
import '../dio/auth_interceptor.dart' as _i839;
import '../dio/dio_module.dart' as _i977;
import '../storage/token_storage.dart' as _i973;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    gh.factory<_i995.ForgetPasswordCubit>(() => _i995.ForgetPasswordCubit());
    gh.factory<_i952.ResetPasswordCubit>(() => _i952.ResetPasswordCubit());
    gh.factory<_i970.VerifyCodeCubit>(() => _i970.VerifyCodeCubit());
    gh.factory<_i179.LoginCubit>(() => _i179.LoginCubit());
    gh.factory<_i404.RegisterCubit>(() => _i404.RegisterCubit());
    gh.lazySingleton<_i973.TokenStorage>(() => _i973.TokenStorage());
    gh.factory<_i839.AuthInterceptor>(
      () => _i839.AuthInterceptor(gh<_i973.TokenStorage>()),
    );
    gh.singleton<_i361.Dio>(() => dioModule.dio(gh<_i839.AuthInterceptor>()));
    gh.lazySingleton<_i541.AuthApiClient>(
      () => _i541.AuthApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i432.AuthRemoteDataSource>(
      () => _i299.AuthRemoteDataSourceImpl(gh<_i541.AuthApiClient>()),
    );
    gh.factory<_i170.AuthRepo>(
      () => _i279.AuthRepoImpl(gh<_i432.AuthRemoteDataSource>()),
    );
    return this;
  }
}

class _$DioModule extends _i977.DioModule {}
