// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'persona_status_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PersonaStatusResponse _$PersonaStatusResponseFromJson(
  Map<String, dynamic> json,
) => PersonaStatusResponse(
  status: $enumDecodeNullable(
    _$PersonaStatusEnumEnumMap,
    json['status'],
    unknownValue: PersonaStatusEnum.UNKNOWN,
  ),
  verificationAttempts: (json['verification_attempts'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$PersonaStatusResponseToJson(
  PersonaStatusResponse instance,
) => <String, dynamic>{
  'status': _$PersonaStatusEnumEnumMap[instance.status],
  'verification_attempts': instance.verificationAttempts,
};

const _$PersonaStatusEnumEnumMap = {
  PersonaStatusEnum.UNKNOWN: 'UNKNOWN',
  PersonaStatusEnum.CREATED: 'CREATED',
  PersonaStatusEnum.INCOMPLETE: 'INCOMPLETE',
  PersonaStatusEnum.FAILED: 'FAILED',
  PersonaStatusEnum.PENDING: 'PENDING',
  PersonaStatusEnum.NEED_REVIEW: 'NEED_REVIEW',
  PersonaStatusEnum.REVOKED: 'REVOKED',
  PersonaStatusEnum.ARCHIVED: 'ARCHIVED',
  PersonaStatusEnum.APPROVED: 'APPROVED',
  PersonaStatusEnum.VERIFICATION_ATTEMPTS_EXCEEDED:
      'VERIFICATION_ATTEMPTS_EXCEEDED',
};
