import 'package:flutter/foundation.dart';

/// File Responsibility: Provide a mock authentication provider for demo and
/// development purposes. This class manages simple login state and exposes an
/// error message when validation fails. It intentionally does not perform real
/// network authentication or persistence.
class AuthProvider extends ChangeNotifier {
  /// Internal login state.
  bool _isLoggedIn = false;

  /// Last error message from login attempts, or `null` when no error.
  String? _errorMessage;

  /// Creates a new [AuthProvider].
  AuthProvider();

  /// Whether the user is currently considered logged in.
  bool get isLoggedIn => _isLoggedIn;

  /// The last error message produced by a login attempt, or `null` when
  /// the state is clean.
  String? get errorMessage => _errorMessage;

  /// Attempts to log in with the provided [email] and [password].
  ///
  /// Validation rules (mock):
  /// - [email] must be non-empty and contain an '@' character.
  /// - [password] must be at least 6 characters long.
  ///
  /// On invalid input this method sets [_errorMessage] and keeps
  /// `_isLoggedIn` false. On success it clears the error and sets
  /// `_isLoggedIn` true. `notifyListeners()` is called in all cases.
  void login({required String email, required String password}) {
    // Simple validation logic (kept inside provider for demo purposes)
    final trimmedEmail = email.trim();

    if (trimmedEmail.isEmpty || !trimmedEmail.contains('@')) {
      _isLoggedIn = false;
      _errorMessage = 'Please enter a valid email address';
      notifyListeners();
      return;
    }

    if (password.length < 6) {
      _isLoggedIn = false;
      _errorMessage = 'Password must be at least 6 characters';
      notifyListeners();
      return;
    }

    // Mock success: no real authentication performed.
    _isLoggedIn = true;
    _errorMessage = null;
    notifyListeners();
  }

  /// Logs the user out by clearing login and error state and notifying
  /// listeners. This is synchronous and does not perform persistence.
  void logout() {
    _isLoggedIn = false;
    _errorMessage = null;
    notifyListeners();
  }
}

