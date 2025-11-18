import 'package:mcp_server_example/services/api.dart';
import 'package:mcp_server_example/tools_handler/gank_tool_handlers.dart';
import 'package:test/test.dart';

const String userName = 'andrarifqi';
const String password = 'Ganknow123.';

void main() {
  final api = ApiService();

  test('gank login', () async {
    final result = await GankToolHandlers.login({
      'loginKey': userName,
      "password": password,
    }, api);
    print("result from login is ${result.content.first.toJson()['text']}");
    print(result.content.first.toJson()['text']);
    expect(result.content.first.toJson()['text'], isNotEmpty);
  });

  test('check access token login', () async {
    final result = await GankToolHandlers.checkAccessToken({}, api);
    print("result from check token ${result.content.first.toJson()['text']}");
    expect(result.content.first.toJson()['text'], isNotEmpty);
  });

  test('check persona status', () async {
    final result = await GankToolHandlers.checkPersonaStatus({}, api);
    expect(result.content.first.toJson()['text'], isNotEmpty);
  });
}
