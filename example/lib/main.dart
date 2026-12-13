import 'package:bluetooth_peripheral/bluetooth_peripheral.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _bluetooth = BluetoothPeripheral.instance;
  bool _isAdvertising = false;

  Future<void> _toggleAdvertising() async {
    if (_isAdvertising) {
      await _bluetooth.stopService();
    } else {
      await _bluetooth.startService('demo-user-id', 'demo_user', 'Demo User');
    }
    if (!mounted) return;
    setState(() => _isAdvertising = !_isAdvertising);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Bluetooth peripheral example')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(_isAdvertising ? 'Advertising' : 'Not advertising'),
              TextButton(
                onPressed: _toggleAdvertising,
                child: Text(_isAdvertising ? 'Stop' : 'Start'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
