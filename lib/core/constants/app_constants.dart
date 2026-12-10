class AppConstants {
  AppConstants._();

  static const String appName = 'JustQlic';
  static const String appVersion = '0.1.0';

  /// Identify the app to Google when a Places key is restricted to it. This is the application id of the
  /// flavor being built; each config/<env>.json sets ANDROID_PACKAGE.
  static const String androidPackage = String.fromEnvironment(
    'ANDROID_PACKAGE',
    defaultValue: 'com.justqlic.app',
  );
  static const String iosBundleId = 'com.valuex.valuexMobile';

  /// Version of the Terms and Conditions text sent with Sign Up; the template has no legal text yet.
  static const String termsVersion = 'template-0';
}
