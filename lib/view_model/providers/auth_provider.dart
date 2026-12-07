import 'package:flutter/material.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/auth_repository.dart';

enum AuthStatus { unauthenticated, authenticating, authenticated, error }

class AuthProvider extends ChangeNotifier {
  final AuthRepository _authRepository;
  
  UserModel? _user;
  AuthStatus _status = AuthStatus.unauthenticated;
  String? _errorMessage;

  AuthProvider(this._authRepository) {
    _init();
  }
  
  Future<void> _init() async {
    await _checkInitialAuth();
    _listenToAuthChanges();
  }

  UserModel? get user => _user;
  AuthStatus get status => _status;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == AuthStatus.authenticating;

  Future<void> _checkInitialAuth() async {
    final sessionUser = _authRepository.currentUser;
    if (sessionUser != null) {
      _user = sessionUser;
      _status = AuthStatus.authenticated;
      notifyListeners();
      // Fetch full profile from DB to get semester etc.
      await refreshUser();
    } else {
      _status = AuthStatus.unauthenticated;
      notifyListeners();
    }
  }

  Future<void> refreshUser() async {
    if (_user == null) return;
    try {
      final dbUser = await _authRepository.getUserProfile(_user!.id);
      if (dbUser != null) {
        _user = dbUser;
        notifyListeners();
      }
    } catch (e) {
      print('[DEBUG] Error refreshing user profile: $e');
    }
  }

  void _listenToAuthChanges() {
    _authRepository.onAuthStateChanged.listen((user) {
      _user = user;
      _status = user != null ? AuthStatus.authenticated : AuthStatus.unauthenticated;
      notifyListeners();
    });
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
    Map<String, dynamic>? metadata,
  }) async {
    _setLoading();
    try {
      _user = await _authRepository.signUp(
        email: email,
        password: password,
        fullName: fullName,
        metadata: metadata,
      );
      _status = AuthStatus.authenticated;
      _errorMessage = null;
    } catch (e) {
      _setError(e.toString());
    } finally {
      notifyListeners();
    }
  }

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    _setLoading();
    try {
      _user = await _authRepository.signInWithEmail(
        email: email,
        password: password,
      );
      _status = AuthStatus.authenticated;
      _errorMessage = null;
    } catch (e) {
      _setError(e.toString());
    } finally {
      notifyListeners();
    }
  }

  Future<void> signInWithGoogle() async {
    _setLoading();
    try {
      _user = await _authRepository.signInWithGoogle();
      _status = AuthStatus.authenticated;
      _errorMessage = null;
    } catch (e) {
      _setError(e.toString());
    } finally {
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _authRepository.signOut();
    _user = null;
    _status = AuthStatus.unauthenticated;
    notifyListeners();
  }

  void _setLoading() {
    _status = AuthStatus.authenticating;
    _errorMessage = null;
    notifyListeners();
  }

  void _setError(String message) {
    _status = AuthStatus.error;
    _errorMessage = message;
  }
  
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
