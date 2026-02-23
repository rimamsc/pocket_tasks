import 'package:json_annotation/json_annotation.dart';

/// Device type/platform.
@JsonEnum(valueField: 'value')
enum DeviceType {
  /// iOS device.
  ios('ios'),

  /// Android device.
  android('android'),

  /// Web platform.
  web('web');

  const DeviceType(this.value);
  final String value;

  static DeviceType fromString(String value) {
    return DeviceType.values.firstWhere(
      (DeviceType e) => e.value == value.toLowerCase(),
      orElse: () => DeviceType.android,
    );
  }
}
