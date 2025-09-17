import 'dart:convert';

import 'package:hands_on_flutter/backend_auth_api.dart';

import '../models/auth_response.dart';

/// The AuthRepository interface that you must implement.
abstract interface class AuthRepository {
  Future<AuthResponse> login({
    required final String email,
    required final String password,
  });
}

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<AuthResponse> login(
      {required String email, required String password}) async {
    // Needs to use BackendAuthApi.loginHandler
    BackendAuthApi authApi = BackendAuthApiImpl();
    String jsonString = await authApi.loginHandler(
      email: email,
      password: password,
    );
    // Handle the Json String returned
    final loginResponse = jsonDecode(jsonString) as Map<String, dynamic>;
    return AuthResponse.fromJson(loginResponse);
  }
}
