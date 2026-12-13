import 'package:bluetooth_peripheral/bluetooth_peripheral.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('dev.nitsche.bluetooth_peripheral/methods');
  final plugin = BluetoothPeripheral.instance;
  final calls = <MethodCall>[];
  var advertising = false;

  setUp(() {
    calls.clear();
    advertising = false;
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      switch (call.method) {
        case 'isAdvertising':
          return advertising;
        case 'startService':
          advertising = true;
          return null;
        case 'stopService':
          advertising = false;
          return null;
      }
      return null;
    });
  });

  tearDown(() {
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
  });

  test('starts with the given profile', () async {
    await plugin.startService('id-1', 'anna', 'Anna');

    expect(calls.last.method, 'startService');
    expect(calls.last.arguments, {'userId': 'id-1', 'username': 'anna', 'displayName': 'Anna'});
    expect(await plugin.isAdvertising, true);
  });

  test('does not start twice', () async {
    await plugin.startService('id-1', 'anna', 'Anna');
    await plugin.startService('id-1', 'anna', 'Anna');

    expect(calls.where((call) => call.method == 'startService').length, 1);
  });

  test('only stops a running service', () async {
    await plugin.stopService();
    expect(calls.where((call) => call.method == 'stopService'), isEmpty);

    await plugin.startService('id-1', 'anna', 'Anna');
    await plugin.stopService();
    expect(await plugin.isAdvertising, false);
  });
}
