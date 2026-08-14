import 'package:dio/dio.dart';
import '../core/constants.dart';
import '../models/card_model.dart';
import '../models/nfc_scan.dart';
import 'storage_service.dart';

class ApiService {
  final StorageService storage;
  late final Dio dio;

  ApiService(this.storage) {
    dio = Dio(BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: const Duration(seconds: 8),
        receiveTimeout: const Duration(seconds: 8)));
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await storage.accessToken();
        if (token != null) options.headers['Authorization'] = 'Bearer $token';
        handler.next(options);
      },
    ));
  }

  Future<Map<String, dynamic>> login(String identifier, String password) async {
    final r = await dio.post('/auth/login',
        data: {'identifier': identifier, 'password': password});
    await storage.saveTokens(r.data['accessToken'], r.data['refreshToken']);
    return r.data;
  }

  Future<Map<String, dynamic>> register(
      String fullName, String email, String password,
      {String phone = '', bool biometricEnabled = false}) async {
    final r = await dio.post('/auth/register', data: {
      'fullName': fullName,
      'email': email,
      'password': password,
      'phone': phone,
      'biometricEnabled': biometricEnabled
    });
    await storage.saveTokens(r.data['accessToken'], r.data['refreshToken']);
    return r.data;
  }

  Future<void> logout() => storage.clear();

  Future<List<PaymentCard>> cards() async {
    final r = await dio.get('/cards');
    return (r.data['cards'] as List)
        .map((e) => PaymentCard.fromJson(e))
        .toList();
  }

  Future<void> saveScan(NfcScanResult result, {bool saveCard = true}) async {
    await dio.post('/scans', data: {
      'technology': result.technology,
      'aid': result.aid,
      'applicationLabel': result.applicationLabel,
      'maskedPan': result.maskedPan,
      'expiry': result.expiry,
      'apduLog': result.apduLog.join('\n'),
      'saveCard': saveCard,
    });
  }

  Future<Map<String, dynamic>> dashboard() async {
    final r = await dio.get('/dashboard');
    return r.data;
  }

  Future<List<Map<String, dynamic>>> scans() async {
    final r = await dio.get('/scans');
    return List<Map<String, dynamic>>.from(r.data['scans']);
  }
}
