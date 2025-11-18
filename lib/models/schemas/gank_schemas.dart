import 'package:json_annotation/json_annotation.dart';
import 'package:mcp_server_example/models/schemas/gank_login_schemas.dart';

part 'gank_schemas.g.dart';

enum SchemaType { object, array, string, number, integer, boolean, nullText }

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class GankSchemas {
  final SchemaType? type;
  final Map<String, dynamic>? properties;
  final List<String>? required;

  const GankSchemas({this.type, this.properties, this.required});

  static const empty = GankSchemas(
    type: SchemaType.object,
    required: [],
    properties: {},
  );

  factory GankSchemas.loginSchemas() {
    return GankSchemas(
      type: SchemaType.object,
      required: ['loginKey', 'password'],
      properties: GankLoginSchemas.login().toJson(),
    );
  }

  factory GankSchemas.fromJson(Map<String, dynamic> json) =>
      _$GankSchemasFromJson(json);

  Map<String, dynamic> toJson() => _$GankSchemasToJson(this);
}
