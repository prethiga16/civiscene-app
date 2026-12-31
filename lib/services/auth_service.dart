class AuthUser {
  final String name;
  final String email;

  const AuthUser({required this.name, required this.email});
}

class AuthException implements Exception {
  final String message;

  const AuthException(this.message);

  @override
  String toString() => message;
}

/// Lightweight in-memory authentication service.
/// Replace the internals with Firebase Auth or your REST API in production.
class AuthService {
  AuthService._();

  static final AuthService instance = AuthService._();

  final Map<String, ({String name, String password})> _users = {
    'demo@civiscene.app': (name: 'Alex Citizen', password: 'Password123'),
  };

  AuthUser? currentUser;

  Future<AuthUser> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final normalized = email.trim().toLowerCase();
    final record = _users[normalized];

    if (record == null || record.password != password) {
      throw const AuthException('Invalid email or password.');
    }

    currentUser = AuthUser(name: record.name, email: normalized);
    return currentUser!;
  }

  Future<AuthUser> register({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final normalized = email.trim().toLowerCase();

    if (_users.containsKey(normalized)) {
      throw const AuthException('An account with this email already exists.');
    }

    _users[normalized] = (name: name.trim(), password: password);
    currentUser = AuthUser(name: name.trim(), email: normalized);
    return currentUser!;
  }

  Future<void> sendPasswordReset({required String email}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final normalized = email.trim().toLowerCase();

    if (!_users.containsKey(normalized)) {
      throw const AuthException('No account found with this email address.');
    }
  }

  void logout() {
    currentUser = null;
  }
}
