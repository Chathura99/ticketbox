import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

final dioProvider = Provider((ref) => DioClient().dio);

final loggerProvider = Provider((ref) => Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
      dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    ),
  ));

class DioClient {

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        contentType: 'application/json',
        headers: {
          'Accept': 'application/json',
        },
      ),
    );

    // Add interceptors
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          logger..d('📤 Request: ${options.method} ${options.path}')
          ..d('Headers: ${options.headers}')
          ..d('Data: ${options.data}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          logger..d('📥 Response: ${response.statusCode} ${response.requestOptions.path}')
          ..d('Data: ${response.data}');
          return handler.next(response);
        },
        onError: (error, handler) {
          logger..e('❌ Error: ${error.message}')
          ..e('Response: ${error.response?.data}');
          return handler.next(error);
        },
      ),
    );
  }
  static const String baseUrl = 'https://api.example.com/v1';

  late Dio dio;
  final logger = Logger();

  void setAuthToken(String token) {
    dio.options.headers['Authorization'] = 'Bearer $token';
  }

  void removeAuthToken() {
    dio.options.headers.remove('Authorization');
  }
}
