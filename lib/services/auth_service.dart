import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class AuthUser {
  const AuthUser({
    required this.fullName,
    required this.email,
    required this.password,
  });

  final String fullName;
  final String email;
  final String password;

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'password': password,
    };
  }

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      fullName: json['fullName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      password: json['password'] as String? ?? '',
    );
  }
}

class AuthResult {
  const AuthResult({
    required this.isSuccess,
    required this.message,
    this.user,
  });

  final bool isSuccess;
  final String message;
  final AuthUser? user;
}

class AuthService {
  AuthService._();

  static const String _usersKey = 'registered_users';
  static const String _sessionKey = 'active_user_email';

  static Future<List<AuthUser>> _getUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final rawUsers = prefs.getStringList(_usersKey) ?? <String>[];

    return rawUsers
        .map((rawUser) => AuthUser.fromJson(jsonDecode(rawUser)))
        .toList();
  }

  static Future<void> _saveUsers(List<AuthUser> users) async {
    final prefs = await SharedPreferences.getInstance();
    final rawUsers =
        users.map((user) => jsonEncode(user.toJson())).toList(growable: false);
    await prefs.setStringList(_usersKey, rawUsers);
  }

  static Future<AuthResult> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final normalizedName = fullName.trim();
    final normalizedEmail = email.trim().toLowerCase();
    final normalizedPassword = password.trim();

    if (normalizedName.isEmpty ||
        normalizedEmail.isEmpty ||
        normalizedPassword.isEmpty) {
      return const AuthResult(
        isSuccess: false,
        message: 'Please complete all fields.',
      );
    }

    final users = await _getUsers();
    final userExists = users.any((user) => user.email == normalizedEmail);

    if (userExists) {
      return const AuthResult(
        isSuccess: false,
        message: 'An account with this email already exists.',
      );
    }

    final user = AuthUser(
      fullName: normalizedName,
      email: normalizedEmail,
      password: normalizedPassword,
    );

    users.add(user);
    await _saveUsers(users);

    return AuthResult(
      isSuccess: true,
      message: 'Registration successful. Please log in.',
      user: user,
    );
  }

  static Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final normalizedPassword = password.trim();

    if (normalizedEmail.isEmpty || normalizedPassword.isEmpty) {
      return const AuthResult(
        isSuccess: false,
        message: 'Please enter your email and password.',
      );
    }

    final users = await _getUsers();
    AuthUser? user;
    for (final entry in users) {
      if (entry.email == normalizedEmail) {
        user = entry;
        break;
      }
    }

    if (user == null || user.password != normalizedPassword) {
      return const AuthResult(
        isSuccess: false,
        message: 'Invalid email or password.',
      );
    }

    await setActiveUserEmail(user.email);

    return AuthResult(
      isSuccess: true,
      message: 'Login successful.',
      user: user,
    );
  }

  static Future<void> setActiveUserEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionKey, email);
  }

  static Future<AuthUser?> getActiveUser() async {
    final prefs = await SharedPreferences.getInstance();
    final activeEmail = prefs.getString(_sessionKey);

    if (activeEmail == null || activeEmail.isEmpty) {
      return null;
    }

    final users = await _getUsers();
    for (final user in users) {
      if (user.email == activeEmail) {
        return user;
      }
    }

    return null;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }
}
