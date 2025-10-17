class AuthService {
  bool _authenticated = false;

  bool get isAuthenticated => _authenticated;

  Future<bool> login(String username, String password) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    final bool isValid = username.trim().isNotEmpty && password.trim().isNotEmpty;
    _authenticated = isValid;
    return _authenticated;
  }

  void logout() {
    _authenticated = false;
  }
}


