import 'package:mcp_server/mcp_server.dart';
import 'package:mcp_server_example/models/schemas/gank_schemas.dart';
import 'package:mcp_server_example/tools_handler/gank_tool_handlers.dart';

class ToolsModel {
  final String name;
  final String description;
  final GankSchemas inputSchema;
  final ToolHandler toolHandler;

  ToolsModel({
    required this.name,
    required this.description,
    required this.toolHandler,
    required this.inputSchema,
  });


}
