import 'package:dio/dio.dart';
import 'storage_service.dart';
import '../core/constants.dart';

class ApiService {
  final Dio _dio;
  final StorageService _storage;

  ApiService(this._storage)
      : _dio = Dio(BaseOptions(
    baseUrl: ApiConfig.baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {'Content-Type': 'application/json'},
  )) {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _storage.getAccessToken();
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
    ));
  }

  Future<Map<String, dynamic>> login(String identifier, String password) async {
    final response = await _dio.post('/auth/login', data: {
      'identifier': identifier,
      'password': password,
    });

    final data = response.data;
    if (data['accessToken'] != null) {
      await _storage.saveAccessToken(data['accessToken']);
    }
    if (data['refreshToken'] != null) {
      await _storage.saveRefreshToken(data['refreshToken']);
    }
    return data;
  }

  Future<Map<String, dynamic>> register(
      String fullName,
      String email,
      String password, {
        String phone = '',
        bool biometricEnabled = false,
      }) async {
    final response = await _dio.post('/auth/register', data: {
      'fullName': fullName,
      'email': email,
      'password': password,
      'phone': phone,
      'biometricEnabled': biometricEnabled,
    });

    final data = response.data;
    if (data['accessToken'] != null) {
      await _storage.saveAccessToken(data['accessToken']);
    }
    if (data['refreshToken'] != null) {
      await _storage.saveRefreshToken(data['refreshToken']);
    }
    return data;
  }

  Future<dynamic> cards() async {
    final response = await _dio.get('/cards');
    return response.data;
  }

  Future<void> saveScan(dynamic scanData) async {
    await _dio.post('/scans', data: scanData is Map ? scanData : scanData.toJson());
  }

  Future<num> getBalance() async {
    final response = await _dio.get('/transfers/balance');
    return response.data['balance'] as num;
  }

  Future<List<dynamic>> getTransfers() async {
    final response = await _dio.get('/transfers');
    return response.data['transfers'] as List<dynamic>;
  }

  Future<Map<String, dynamic>> createTransfer(
      String recipient,
      num amount, {
        String recipientName = '',
        String note = '',
      }) async {
    final response = await _dio.post('/transfers', data: {
      'recipient': recipient,
      'recipientName': recipientName,
      'amount': amount,
      'note': note,
    });
    return response.data as Map<String, dynamic>;
  }

  Future<void> logout() async {
    await _storage.clearTokens();
  }
}