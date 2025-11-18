// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gank_login_schemas.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GankLoginSchemas _$GankLoginSchemasFromJson(Map<String, dynamic> json) =>
    GankLoginSchemas(
      loginKey: GankSchemaProperties.fromJson(
        json['loginKey'] as Map<String, dynamic>,
      ),
      password: GankSchemaProperties.fromJson(
        json['password'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$GankLoginSchemasToJson(GankLoginSchemas instance) =>
    <String, dynamic>{
      'loginKey': instance.loginKey.toJson(),
      'password': instance.password.toJson(),
    };
