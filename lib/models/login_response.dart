import 'package:json_annotation/json_annotation.dart';

part 'login_response.g.dart';

@JsonSerializable()
class UserLoginResponse {
  final String? accessToken;
  final String? password;
  final String? challengeToken;

  UserLoginResponse(this.accessToken, this.password, this.challengeToken);

  factory UserLoginResponse.fromJson(Map<String, dynamic> json) =>
      _$UserLoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserLoginResponseToJson(this);
}
