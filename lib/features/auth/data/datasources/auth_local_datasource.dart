import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/failures.dart';
import '../models/user_model.dart';

/// Local data source untuk auth (tanpa API karena dev mode).
abstract class AuthLocalDataSource {
  Future<void> saveUser(UserModel user);
  Future<UserModel?> getUser();
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> clearAuth();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage _secureStorage;
  final SharedPreferences _prefs;

  AuthLocalDataSourceImpl(this._secureStorage, this._prefs);

  @override
  Future<void> saveUser(UserModel user) async {
    await _prefs.setString(
      AppConstants.userDataKey,
      jsonEncode(user.toJson()),
    );
  }

  @override
  Future<UserModel?> getUser() async {
    final userJson = _prefs.getString(AppConstants.userDataKey);
    if (userJson == null) return null;

    try {
      final json = jsonDecode(userJson) as Map<String, dynamic>;
      return UserModel.fromJson(json);
    } catch (e) {
      throw CacheFailure('Failed to parse user from cache');
    }
  }

  @override
  Future<void> saveToken(String token) async {
    await _secureStorage.write(
      key: AppConstants.accessTokenKey,
      value: token,
    );
  }

  @override
  Future<String?> getToken() async {
    return await _secureStorage.read(key: AppConstants.accessTokenKey);
  }

  @override
  Future<void> clearAuth() async {
    await _prefs.remove(AppConstants.userDataKey);
    await _secureStorage.delete(key: AppConstants.accessTokenKey);
  }
}
