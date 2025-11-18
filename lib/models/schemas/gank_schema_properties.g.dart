// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gank_schema_properties.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GankSchemaProperties _$GankSchemaPropertiesFromJson(
  Map<String, dynamic> json,
) => GankSchemaProperties(
  type: $enumDecode(_$SchemaTypeEnumMap, json['type']),
  description: json['description'] as String,
);

Map<String, dynamic> _$GankSchemaPropertiesToJson(
  GankSchemaProperties instance,
) => <String, dynamic>{
  'type': _$SchemaTypeEnumMap[instance.type]!,
  'description': instance.description,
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
