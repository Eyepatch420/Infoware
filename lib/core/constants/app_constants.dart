/// File Responsibility: Application-wide constants used across the app.
///
/// This file centralizes primitive configuration values (strings, numbers,
/// durations) that are safe to keep in source control and used throughout the
/// codebase. Keep this file free of logic.
class AppConstants {
  AppConstants._();

  /// The application's display name.
  static const String appName = 'API Getting';

  /// Default spacing/padding used in layouts (logical pixels).
  static const double defaultPadding = 16.0;

  /// Default animation duration used for small UI transitions.
  static const Duration animationDuration = Duration(milliseconds: 200);
} 
