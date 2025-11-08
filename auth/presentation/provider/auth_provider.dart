import 'package:internshipproject/features/auth/domain/auth_model.dart';
import 'package:internshipproject/features/auth/domain/auth_repo.dart';
import 'package:internshipproject/features/auth/presentation/provider/auth_dependency_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';

class AuthController extends Notifier<AuthModel?> {
  AuthRepo get repo => ref.read(authRepoProvider);
  static const FlutterSecureStorage _storage = FlutterSecureStorage();
  static const String _keyAuthData = 'auth_user_data';

  @override
  AuthModel? build() {
    _loadFromStorage();
    return null;
  }

  Future<void> _loadFromStorage() async {
    final rawAuth = await _storage.read(key: _keyAuthData);
    if (rawAuth != null) {
      state = AuthModel.fromRawJson(rawAuth);
    }
  }

  Future<void> login({required String username, required String password}) async {
    final auth = await repo.login(username: username, password: password);
    await _storage.write(key: _keyAuthData, value: json.encode(auth.toJson()));
    state = auth;
  }

  Future<void> logout() async {
    await _storage.delete(key: _keyAuthData);
    state = null;
  }
}

final authControllerProvider =
    NotifierProvider<AuthController, AuthModel?>(AuthController.new);
