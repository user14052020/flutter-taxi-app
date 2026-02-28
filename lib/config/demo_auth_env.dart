class DemoAuthEnv {
  static const String enabledRaw =
      String.fromEnvironment('DEMO_AUTH_ENABLED', defaultValue: 'true');

  static const String adminEmail =
      String.fromEnvironment('DEMO_ADMIN_EMAIL', defaultValue: '');
  static const String adminPassword =
      String.fromEnvironment('DEMO_ADMIN_PASSWORD', defaultValue: '');

  static const String driverEmail =
      String.fromEnvironment('DEMO_DRIVER_EMAIL', defaultValue: '');
  static const String driverPassword =
      String.fromEnvironment('DEMO_DRIVER_PASSWORD', defaultValue: '');

  static const String clientEmail =
      String.fromEnvironment('DEMO_CLIENT_EMAIL', defaultValue: '');
  static const String clientPassword =
      String.fromEnvironment('DEMO_CLIENT_PASSWORD', defaultValue: '');

  static const String mapboxPublicToken =
      String.fromEnvironment('DEMO_MAPBOX_PUBLIC_TOKEN', defaultValue: '');

  static bool get isEnabled => enabledRaw.toLowerCase() != 'false';
}
