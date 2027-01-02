import 'package:flowerly_app_elevate/features/auth/data/models/user_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auth_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class AuthResponseModel {
  const AuthResponseModel({this.message, this.user, this.token});

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseModelFromJson(json);

  final String? message;
  final UserModel? user;
  final String? token;

  Map<String, dynamic> toJson() => _$AuthResponseModelToJson(this);
}