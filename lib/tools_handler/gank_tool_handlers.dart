import 'package:mcp_server/mcp_server.dart';
import 'package:mcp_server_example/models/login_response.dart';
import 'package:mcp_server_example/models/persona_status_response.dart';

import '../services/api.dart';


class GankToolHandlers {
  static final List<String> availableToolsAfterLogin = ['checkPersonaStatus'];

  static Future<CallToolResult> checkPersonaStatus(
    Map<String, dynamic> arguments,
    ApiService api,
  ) async {
    if (api.bearerToken == null) {
      return CallToolResult(
        content: [
          TextContent(
            text: "You are not logged in, please login first",
          ),
        ],
      );
    }
    final response = await api.get('/auth/verify-id/status');
    final personaStatus = PersonaStatusResponse.fromJson(response);
    final result = 'Status is: ${personaStatus.status?.toText}';
    return CallToolResult(content: [TextContent(text: result)]);
  }

  static Future<CallToolResult> checkAccessToken(
    Map<String, dynamic> arguments,
    ApiService api,
  ) async {
    if (api.bearerToken == null) {
      return CallToolResult(
        content: [
          TextContent(
            text: "You are not logged in, because empty access token",
          ),
        ],
      );
    } else {
      return CallToolResult(content: [TextContent(text: "You are logged in")]);
    }
  }

  static Future<CallToolResult> login(
    Map<String, dynamic> arguments,
    ApiService api,
  ) async {
    final response = await api.post('/users/login', arguments, useV1Api: true);
    final loginResponse = UserLoginResponse.fromJson(response);
    if (loginResponse.challengeToken != null) {
      final result = 'Need disable otp';
      return CallToolResult(content: [TextContent(text: result)]);
    }
    if (loginResponse.accessToken == null) {
      final result = 'Failed to login';
      return CallToolResult(content: [TextContent(text: result)]);
    }
    api.setAccessToken(loginResponse.accessToken!);
    final result =
        'You are logged in, available command:\n${availableToolsAfterLogin.join("\n")}';
    return CallToolResult(content: [TextContent(text: result)]);
  }
}
