import 'dart:async';

import 'package:dsh_app/runtime/phone_session_lifecycle.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../packages/dsh_client/test/support/fake_dsh.dart';

/// A connected client over the real fake Host, with its `$events` stream open.
Future<(FakeDsh, DshClient)> _connect() async {
  final host = await FakeDsh.start();
  final connection = DshConnection(host.baseUri);
  await connection.login(FakeDsh.token);
  final client = DshClient.withCarrier(DshHttpCarrier(connection));
  await client.mux.ready();
  return (host, client);
}

Future<void> _status(FakeDsh host, DshClient client, String session, {required bool running}) async {
  final receipt = client.mux.hostEventReceipts.firstWhere(
    (r) => r.event is SessionStatusEvent && (r.event as SessionStatusEvent).sessionId == session,
  );
  host.sockets.last.event({
    'type': 'emit',
    'event': 'api-session/status',
    'args': [session, running],
  });
  await receipt;
}

void main() {
  test('reports current local turn starts and authoritative removals, including text-only turns', () async {
    final (host, client) = await _connect();
    addTearDown(host.close);
    final signals = <(int, String, bool)>[];
    final close = observePhoneSessionLifecycle(client.mux, () async => 7, (launch, session, removed) async {
      signals.add((launch, session, removed));
    });
    addTearDown(close);
    await _status(host, client, 'chat', running: true);
    await _status(host, client, 'chat', running: true);
    await _status(host, client, 'chat', running: false);
    await _status(host, client, 'chat', running: true);
    final receipt = client.mux.hostEventReceipts.firstWhere((r) => r.event is SessionRemovedEvent);
    host.sockets.last.event({
      'type': 'emit',
      'event': 'api-session/removed',
      'args': ['chat'],
    });
    await receipt;
    await Future<void>.delayed(Duration.zero);
    expect(signals, [(7, 'chat', false), (7, 'chat', false), (7, 'chat', true)]);
  });

  for (final dropMux in [false, true]) {
    test('drops an earlier removal while the native generation is pending (dropMux=$dropMux)', () async {
      final (host, client) = await _connect();
      addTearDown(host.close);
      final launch = Completer<int?>();
      final signals = <String>[];
      final close = observePhoneSessionLifecycle(client.mux, () => launch.future, (_, session, _) async {
        signals.add(session);
      });
      final receipt = client.mux.hostEventReceipts.firstWhere((r) => r.event is SessionRemovedEvent);
      host.sockets.last.event({
        'type': 'emit',
        'event': 'api-session/removed',
        'args': ['old'],
      });
      await receipt;
      if (dropMux) {
        await client.mux.close();
      } else {
        close();
      }
      launch.complete(19);
      await Future<void>.delayed(Duration.zero);
      expect(signals, isEmpty);
      if (dropMux) close();
    });
  }
}
