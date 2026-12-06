import 'dart:async';
import 'dart:io';

import 'package:dsh_app/runtime/android_background_turns.dart';
import 'package:dsh_app/runtime/background_protection.dart';
import 'package:dsh_app/runtime/runtime_bridge.dart';
import 'package:dsh_app/runtime/runtime_state.dart';
import 'package:dsh_app/state/android_features.dart';
import 'package:dsh_app/state/connection_state.dart';
import 'package:dsh_app/state/hosts_state.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../packages/dsh_client/test/support/fake_dsh.dart';

class _Client extends DshClient {
  _Client(this.source) : super.withCarrier(source.carrier);
  final DshClient source;
  final snapshots = <Completer<List<SessionSummary>>>[];

  @override
  DshMux get mux => source.mux;

  @override
  Future<List<SessionSummary>> listSessions() {
    final read = Completer<List<SessionSummary>>();
    snapshots.add(read);
    return read.future;
  }
}

class _Local extends LocalConnectionController {
  _Local(this.client);
  final DshClient client;

  @override
  Future<HostConnection?> build() async => HostConnection(client: client, isLocal: true);
}

class _Selected extends ActiveHostController {
  @override
  HostRef build() => HostRef.local;

  @override
  void select(HostRef host) => state = host;
}

class _Bridge extends RuntimeBridge {
  final signals = <bool>[];

  @override
  Future<void> setTurnRunning(bool running) async => signals.add(running);
}

List<SessionSummary> _running(String id) => [
  SessionSummary.fromJson({'sessionId': id, 'running': true}),
];

void main() {
  // The session lifecycle reads the phone channel; without a native host it reports not ready.
  TestWidgetsFlutterBinding.ensureInitialized();
  // The binding answers every HttpClient request with 400; the companion host below is real.
  HttpOverrides.global = null;
  test('keeps only current local work, never restoring a finished turn from a late snapshot', () async {
    final host = await FakeDsh.start();
    addTearDown(host.close);
    final connection = DshConnection(host.baseUri);
    await connection.login(FakeDsh.token);
    final real = DshClient.withCarrier(DshHttpCarrier(connection));
    await real.mux.ready();
    final client = _Client(real);
    Future<void> proof({String session = 'task', bool running = true}) async {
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
    final bridge = _Bridge();
    final container = ProviderContainer(
      overrides: [
        operatingSystemProvider.overrideWithValue('android'),
        activeHostProvider.overrideWith(_Selected.new),
        localConnectionProvider.overrideWith(() => _Local(client)),
        runtimeBridgeProvider.overrideWithValue(bridge),
        backgroundProtectionProvider.overrideWith(
          (ref) => const BackgroundProtection(supported: true, audioEnabled: true),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.listen(androidBackgroundTurnsProvider, (_, _) {});
    await container.read(backgroundProtectionProvider.future);
    await container.read(localConnectionProvider.future);
    await container.pump();
    expect(client.snapshots, hasLength(1));

    await proof(session: 'first', running: true);
    await proof(session: 'second', running: true);
    await proof(session: 'first', running: false);
    expect(bridge.signals, [true]);
    await proof(session: 'second', running: false);
    expect(bridge.signals, [true, false]);
    client.snapshots[0].complete(_running('first'));
    await container.pump();
    expect(bridge.signals, [true, false]);

    await proof();
    final selected = container.read(activeHostProvider.notifier);
    selected.select(const HostRef.ssh('remote'));
    await container.pump();
    expect(bridge.signals, [true, false, true, false]);
    await proof();
    expect(bridge.signals, [true, false, true, false]);

    selected.select(HostRef.local);
    await container.pump();
    expect(client.snapshots, hasLength(2));
    await proof();
    await client.mux.close();
    client.snapshots[1].complete(_running('task'));
    await container.pump();
    expect(bridge.signals, [true, false, true, false, true, false]);
  });
}
