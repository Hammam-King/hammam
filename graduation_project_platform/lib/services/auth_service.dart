import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import 'api_client.dart';

/// Authentication service for handling user authentication
class AuthService {
  final ApiClient _apiClient;
  final SharedPreferences _prefs;

  AuthService(this._apiClient, this._prefs);

  /// Login user
  Future<User> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.post(
        '/api/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      final data = response.data as Map<String, dynamic>;
      final token = data['token'] as String;
      final userData = data['user'] as Map<String, dynamic>;

      // Save token and user data
      await _prefs.setString('auth_token', token);
      await _prefs.setString('user_data', jsonEncode(userData));

      return User.fromJson(userData);
    } catch (e) {
      throw Exception('Login failed: ${e.toString()}');
    }
  }

  /// Register new user
  Future<User> register({
    required String name,
    required String email,
    required String password,
    required UserType type,
    String? college,
    String? department,
    String? companyName,
  }) async {
    try {
      final response = await _apiClient.post(
        '/api/auth/register',
        data: {
          'name': name,
          'email': email,
          'password': password,
          'type': type.name,
          'college': college,
          'department': department,
          'company_name': companyName,
        },
      );

      final data = response.data as Map<String, dynamic>;
      final token = data['token'] as String;
      final userData = data['user'] as Map<String, dynamic>;

      // Save token and user data
      await _prefs.setString('auth_token', token);
      await _prefs.setString('user_data', jsonEncode(userData));

      return User.fromJson(userData);
    } catch (e) {
      throw Exception('Registration failed: ${e.toString()}');
    }
  }

  /// Logout user
  Future<void> logout() async {
    try {
      await _apiClient.post('/api/auth/logout');
    } catch (e) {
      // Continue with local logout even if API call fails
    } finally {
      await _prefs.remove('auth_token');
      await _prefs.remove('user_data');
    }
  }

  /// Request password reset
  Future<void> requestPasswordReset(String email) async {
    try {
      await _apiClient.post(
        '/api/auth/forgot-password',
        data: {'email': email},
      );
    } catch (e) {
      throw Exception('Password reset request failed: ${e.toString()}');
    }
  }

  /// Reset password with token
  Future<void> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    try {
      await _apiClient.post(
        '/api/auth/reset-password',
        data: {
          'token': token,
          'password': newPassword,
        },
      );
    } catch (e) {
      throw Exception('Password reset failed: ${e.toString()}');
    }
  }

  /// Get current user from local storage
  User? getCurrentUser() {
    final userDataString = _prefs.getString('user_data');
    if (userDataString == null) return null;

    try {
      final userData = jsonDecode(userDataString) as Map<String, dynamic>;
      return User.fromJson(userData);
    } catch (e) {
      return null;
    }
  }

  /// Check if user is logged in
  bool isLoggedIn() {
    return _prefs.getString('auth_token') != null;
  }

  /// Get auth token
  String? getAuthToken() {
    return _prefs.getString('auth_token');
  }

  /// Update user data in local storage
  Future<void> updateUserData(User user) async {
    await _prefs.setString('user_data', jsonEncode(user.toJson()));
  }

  /// Verify email
  Future<void> verifyEmail(String token) async {
    try {
      await _apiClient.post(
        '/api/auth/verify-email',
        data: {'token': token},
      );
    } catch (e) {
      throw Exception('Email verification failed: ${e.toString()}');
    }
  }

  /// Refresh auth token
  Future<String> refreshToken() async {
    try {
      final response = await _apiClient.post('/api/auth/refresh');
      final data = response.data as Map<String, dynamic>;
      final newToken = data['token'] as String;

      await _prefs.setString('auth_token', newToken);
      return newToken;
    } catch (e) {
      throw Exception('Token refresh failed: ${e.toString()}');
    }
  }
}
