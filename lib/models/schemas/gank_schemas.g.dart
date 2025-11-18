// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gank_schemas.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GankSchemas _$GankSchemasFromJson(Map<String, dynamic> json) => GankSchemas(
  type: $enumDecodeNullable(_$SchemaTypeEnumMap, json['type']),
  properties: json['properties'] as Map<String, dynamic>?,
  required: (json['required'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$GankSchemasToJson(GankSchemas instance) =>
    <String, dynamic>{
      'type': ?_$SchemaTypeEnumMap[instance.type],
      'properties': ?instance.properties,
      'required': ?instance.required,
    };

const _$SchemaTypeEnumMap = {
  SchemaType.object: 'object',
  SchemaType.array: 'array',
  SchemaType.string: 'string',
  SchemaType.number: 'number',
  SchemaType.integer: 'integer',
  SchemaType.boolean: 'boolean',
  SchemaType.nullText: 'nullText',
};
