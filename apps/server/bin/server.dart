import 'dart:io';

void main(List<String> arguments) async {
  final server = await HttpServer.bind(InternetAddress.anyIPv4, 8080);
  await for (final request in server) {
    print('host:${request.headers.host} url:${request.uri}');
    final response = request.response;
    response.write('Hello from server');
    response.close();
  }
}
