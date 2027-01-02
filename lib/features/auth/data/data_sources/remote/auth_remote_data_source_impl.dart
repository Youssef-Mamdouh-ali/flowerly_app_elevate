import 'package:flowerly_app_elevate/features/auth/data/api/auth_api_client.dart';
import 'package:flowerly_app_elevate/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._apiClient);

  final AuthApiClient _apiClient;
}