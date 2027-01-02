import 'package:flowerly_app_elevate/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:flowerly_app_elevate/features/auth/domain/repo/auth_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthRepo)
class AuthRepoImpl implements AuthRepo {
  const AuthRepoImpl(this._remoteDataSource);

  final AuthRemoteDataSource _remoteDataSource;
}