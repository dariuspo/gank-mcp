import 'package:json_annotation/json_annotation.dart';
import 'package:mcp_server_example/models/schemas/gank_schema_properties.dart';
import 'package:mcp_server_example/models/schemas/gank_schemas.dart';

part 'gank_login_schemas.g.dart';

@JsonSerializable(explicitToJson: true)
class GankLoginSchemas {
  final GankSchemaProperties loginKey;
  final GankSchemaProperties password;

  GankLoginSchemas({required this.loginKey, required this.password});

  factory GankLoginSchemas.login() {
    return GankLoginSchemas(
      loginKey: GankSchemaProperties(
        type: SchemaType.string,
        description: "Gank username",
      ),
      password: GankSchemaProperties(
        type: SchemaType.string,
        description: "Gank password",
      ),
    );
  }

  factory GankLoginSchemas.fromJson(Map<String, dynamic> json) =>
      _$GankLoginSchemasFromJson(json);

  Map<String, dynamic> toJson() => _$GankLoginSchemasToJson(this);
}
