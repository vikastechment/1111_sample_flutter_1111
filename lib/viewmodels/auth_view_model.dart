import 'package:flutter/foundation.dart';
import 'package:sample_flutter_app/services/auth_service.dart';

class AuthViewModel extends ChangeNotifier {
  AuthViewModel(this._authService);

  final AuthService _authService;

  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _authService.isAuthenticated;

  Future<bool> login(String username, String password) async {
    if (_isLoading) return false;
    _setLoading(true);
    _setError(null);
    try {
      final bool ok = await _authService.login(username, password);
      return ok;
    } catch (e) {
      _setError('Failed to login');
      return false;
    } finally {
      _setLoading(false);
      notifyListeners();
    }
  }

  void logout() {
    _authService.logout();
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? value) {
    _errorMessage = value;
    notifyListeners();
  }
}


