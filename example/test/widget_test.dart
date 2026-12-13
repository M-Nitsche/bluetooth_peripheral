import 'package:bluetooth_peripheral_example/main.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('the button starts and stops advertising', (tester) async {
    var advertising = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('dev.nitsche.bluetooth_peripheral/methods'),
      (call) async {
        if (call.method == 'startService') advertising = true;
        if (call.method == 'stopService') advertising = false;
        return call.method == 'isAdvertising' ? advertising : null;
      },
    );
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();
    expect(advertising, true);
    expect(find.text('Advertising'), findsOneWidget);

    await tester.tap(find.text('Stop'));
    await tester.pumpAndSettle();
    expect(advertising, false);
    expect(find.text('Not advertising'), findsOneWidget);
  });
}
