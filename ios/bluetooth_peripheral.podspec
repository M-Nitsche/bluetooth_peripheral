#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint bluetooth_peripheral.podspec' to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'bluetooth_peripheral'
  s.version          = '0.1.0'
  s.summary          = 'Advertise a user profile over Bluetooth Low Energy.'
  s.description      = <<-DESC
Turns an iPhone into a Bluetooth Low Energy peripheral that advertises a user profile.
                       DESC
  s.homepage         = 'https://github.com/M-Nitsche/bluetooth_peripheral'
  s.license          = { :file => '../LICENSE' }
  s.author           = 'Maximilian Nitsche'
  s.source           = { :path => '.' }
  s.source_files = 'Classes/**/*'
  s.dependency 'Flutter'
  s.platform = :ios, '8.0'

  # Flutter.framework does not contain a i386 slice. Only x86_64 simulators are supported.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'VALID_ARCHS[sdk=iphonesimulator*]' => 'x86_64' }
  s.swift_version = '5.0'
end
