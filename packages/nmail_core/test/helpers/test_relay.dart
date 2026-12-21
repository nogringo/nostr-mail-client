import 'dart:convert';
import 'dart:io';

/// A relay on this machine, holding the events it receives.
class TestRelay {
  TestRelay._(this._server) {
    _server.transform(WebSocketTransformer()).listen((socket) {
      _sockets.add(socket);
      socket.listen((message) => _onMessage(socket, jsonDecode(message)));
    });
  }

  static Future<TestRelay> start() async =>
      TestRelay._(await HttpServer.bind(InternetAddress.loopbackIPv4, 0));

  final HttpServer _server;
  final _sockets = <WebSocket>[];
  final events = <Map<String, dynamic>>[];

  String get url => 'ws://localhost:${_server.port}';

  Iterable<Map<String, dynamic>> ofKind(int kind) =>
      events.where((event) => event['kind'] == kind);

  void _onMessage(WebSocket socket, List<dynamic> message) {
    void send(List<Object?> answer) => socket.add(jsonEncode(answer));
    switch (message.first) {
      case 'EVENT':
        final event = message[1] as Map<String, dynamic>;
        events.add(event);
        send(['OK', event['id'], true, '']);
      case 'REQ':
        for (final event in events) {
          if (message.skip(2).any((filter) => _matches(filter, event))) {
            send(['EVENT', message[1], event]);
          }
        }
        send(['EOSE', message[1]]);
    }
  }

  static bool _matches(
    Map<String, dynamic> filter,
    Map<String, dynamic> event,
  ) {
    bool allows(String key, Object? value) =>
        (filter[key] as List?)?.contains(value) ?? true;
    final names = filter['#d'] as List?;
    return allows('kinds', event['kind']) &&
        allows('authors', event['pubkey']) &&
        (names == null ||
            (event['tags'] as List).any(
              (tag) => tag[0] == 'd' && names.contains(tag[1]),
            ));
  }

  Future<void> stop() async {
    for (final socket in _sockets) {
      await socket.close();
    }
    await _server.close(force: true);
  }
}
