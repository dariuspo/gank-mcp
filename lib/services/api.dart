// api_service.dart
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mcp_server/mcp_server.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();

  factory ApiService() => _instance;

  ApiService._internal();

  final String baseUrl = 'https://staging-api-v2.gamepal.gg';
  final String baseUrlV1 = 'https://api-staging.gamepal.gg/v1';
  final List<String> publicEndpoint = ['/users/login'];
  String? bearerToken;
  final Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  void setHeader(String key, String value) => _headers[key] = value;

  void removeHeader(String key) => _headers.remove(key);

  void setAccessToken(String value) {
    bearerToken = value;
    _headers['Authorization'] = 'Bearer $bearerToken';
  }

  Future<Map<String, dynamic>> get(
    String endpoint, {
    bool useV1Api = false,
  }) async {
    if (bearerToken == null && !publicEndpoint.contains(endpoint)) {
      throw McpError('You need call login first');
    }
    final base = useV1Api ? baseUrlV1 : baseUrl;
    final uri = Uri.parse('$base$endpoint');
    final response = await http.get(uri, headers: _headers);
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> body, {
    bool useV1Api = false,
  }) async {
    if (bearerToken == null && !publicEndpoint.contains(endpoint)) {
      throw McpError('You need call login first');
    }

    final base = useV1Api ? baseUrlV1 : baseUrl;
    final uri = Uri.parse('$base$endpoint');
    final response = await http.post(
      uri,
      headers: _headers,
      body: jsonEncode(body),
    );
    return _handleResponse(response);
  }

  Map<String, dynamic> _handleResponse(http.Response res) {
    if (res.statusCode >= 200 && res.statusCode < 300) {
      final decodedMap = jsonDecode(res.body);
      return decodedMap['data'] ?? decodedMap;
    } else {
      throw McpError('Failed to fetch data: ${res.statusCode} ${res.body}');
    }
  }
}
