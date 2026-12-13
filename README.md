# bluetooth_peripheral

A Flutter plugin for iOS that advertises a user profile over Bluetooth Low Energy, so nearby phones can find each other without a server.

I wrote it in 2020 for [Gym With Me](https://github.com/M-Nitsche/gym-with-me), where people add friends by standing next to each other.

## How it works

While it is running, the phone offers one Bluetooth service with three values that others can read: user id, username and display name. The other phone scans for the service with any Bluetooth plugin that can act as a central.

| Value | UUID |
| --- | --- |
| Service | `50189210-7EB7-4502-BAFE-8E95DCC9C536` |
| User id | `11967A3A-B135-449B-8117-739A62332697` |
| Username | `2E46E42B-364A-4A82-B843-6FBAAB1315D8` |
| Display name | `9C245CA3-2250-43F4-8232-FDDB31025BA3` |

## Using it

Add it to `pubspec.yaml`:

```yaml
dependencies:
  bluetooth_peripheral:
    git: https://github.com/M-Nitsche/bluetooth_peripheral
```

Add `NSBluetoothAlwaysUsageDescription` to your `Info.plist`, then:

```dart
final bluetooth = BluetoothPeripheral.instance;

await bluetooth.startService('user-id', 'username', 'Display name');
bluetooth.getAdvertisingStateChange().listen(print);
await bluetooth.stopService();
```

## Limits

It only works on iOS, and the service and its three values are fixed. Anyone nearby can read them, so do not put anything private in there.

The Swift part is based on [Bluetooth-LE-IOS-Swift](https://github.com/ormaa/Bluetooth-LE-IOS-Swift) by Olivier Robin.
