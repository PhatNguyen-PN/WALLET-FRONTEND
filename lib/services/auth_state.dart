import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user.dart';
import 'api_service.dart';
import 'storage_service.dart';
import 'package:dio/dio.dart';
final storageProvider = Provider<StorageService>((ref) => StorageService());
final apiProvider = Provider<ApiService>((ref) => ApiService(ref.read(storageProvider)));

class AuthState {
  final User? user;
  final bool loading;
  const AuthState({this.user, this.loading = false});
}

class AuthController extends StateNotifier<AuthState> {
  final ApiService api;
  AuthController(this.api): super(const AuthState());

  Future<bool> login(String identifier, String password) async {
    state = const AuthState(loading: true);
    try {
      final data = await api.login(identifier, password);
      state = AuthState(user: User.fromJson(data['user']));
      return true;
    } catch (_) {
      state = const AuthState();
      return false;
    }
  }

  Future<bool> register(String name, String email, String password, String phone, bool biometric) async {
    state = const AuthState(loading: true);
    try {
      final data = await api.register(name, email, password, phone: phone, biometricEnabled: biometric);
      state = AuthState(user: User.fromJson(data['user']));
      return true;
    } catch (e) {
      if (e is DioException) {
        print("LỖI ĐĂNG KÝ - STATUS: ${e.response?.statusCode}");
        print("LỖI ĐĂNG KÝ - BODY: ${e.response?.data}");
      } else {
        print("LỖI ĐĂNG KÝ THỰC TẾ: $e");
      }
      state = const AuthState();
      return false;
    }
  }

  Future<void> logout() async {
    await api.logout();
    state = const AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthController, AuthState>((ref) => AuthController(ref.read(apiProvider)));