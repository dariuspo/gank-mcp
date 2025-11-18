import 'package:json_annotation/json_annotation.dart';
import 'package:mcp_server_example/models/schemas/gank_schemas.dart';

part 'gank_schema_properties.g.dart';

@JsonSerializable(explicitToJson: true)
class GankSchemaProperties {
  final SchemaType type;
  final String description;

  GankSchemaProperties({required this.type, required this.description});

  factory GankSchemaProperties.fromJson(Map<String, dynamic> json) =>
      _$GankSchemaPropertiesFromJson(json);

  Map<String, dynamic> toJson() => _$GankSchemaPropertiesToJson(this);
}
