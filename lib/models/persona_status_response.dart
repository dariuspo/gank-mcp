import 'package:json_annotation/json_annotation.dart';

part 'persona_status_response.g.dart';

@JsonSerializable()
class PersonaStatusResponse {
  @JsonKey(unknownEnumValue: PersonaStatusEnum.UNKNOWN)
  final PersonaStatusEnum? status;
  @JsonKey(name: 'verification_attempts')
  final int verificationAttempts;

  PersonaStatusResponse({this.status, this.verificationAttempts = 0});

  factory PersonaStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$PersonaStatusResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PersonaStatusResponseToJson(this);
}

enum PersonaStatusEnum {
  UNKNOWN,
  CREATED,
  INCOMPLETE,
  FAILED,
  PENDING,
  NEED_REVIEW,
  REVOKED,
  ARCHIVED,
  APPROVED,
  VERIFICATION_ATTEMPTS_EXCEEDED,
}

extension PersonaStatusEnumExtensions on PersonaStatusEnum {
  String get toText {
    switch (this) {
      case PersonaStatusEnum.VERIFICATION_ATTEMPTS_EXCEEDED:
        return "Attempts Exceeded";
      case PersonaStatusEnum.UNKNOWN:
      case PersonaStatusEnum.CREATED:
        return "Verification have not Started";
      case PersonaStatusEnum.INCOMPLETE:
        return "Verification incomplete";

      case PersonaStatusEnum.FAILED:
        return "Verification failed";

      case PersonaStatusEnum.PENDING:
        return "Verification pending";

      case PersonaStatusEnum.APPROVED:
        return "Verification approved";

      case PersonaStatusEnum.NEED_REVIEW:
        return "Verification need review";

      case PersonaStatusEnum.REVOKED:
        return "Verification revoked";

      case PersonaStatusEnum.ARCHIVED:
        return "Verification archived";
    }
  }
}
