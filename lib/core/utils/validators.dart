/// File Responsibility: Reusable form validators used by UI forms.
///
/// Keep validations simple, deterministic and free of side effects so they can
/// be used in unit tests and UI form validators.
class Validators {
  Validators._();

  /// Validates an email address string.
  ///
  /// Returns a user-facing error message if the value is invalid or `null` if
  /// the value passes validation. This follows the Flutter `FormField` style.
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    }

    // Simple RFC-agnostic check for the presence of an '@' and a dot after it.
    final trimmed = value.trim();
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(trimmed)) {
      return 'Please enter a valid email address';
    }

    return null;
  }

  /// Validates a password according to minimal rules.
  ///
  /// Returns an error message if the password is invalid, otherwise `null`.
  /// Current rule: non-empty and at least 6 characters.
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }
} 
