import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/auth_models.dart';
import '../network/auth_api_service.dart';
import '../network/dio_client.dart';

final authRepositoryProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  final authApiService = AuthApiService(dio);
  return AuthRepository(authApiService);
});

class AuthRepository {
  AuthRepository(this._apiService);
  final AuthApiService _apiService;

  Future<LoginResponse> login(String email, String password) async {
    try {
      // final request = LoginRequest(email: email, password: password);
      // return await _apiService.login(request);
      // Sample response for debugging
      final response = LoginResponse(
          token: 'sample_token', user: User(id: '1', email: email));
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<LoginResponse> socialLogin(String provider, String token) async {
    try {
      final request = SocialLoginRequest(provider: provider, token: token);
      return await _apiService.socialLogin(request);
    } catch (e) {
      rethrow;
    }
  }

  Future<SendOtpResponse> sendOtp(String phone) async {
    try {
      final request = SendOtpRequest(phone: phone);
      return await _apiService.sendOtp(request);
    } catch (e) {
      rethrow;
    }
  }

  Future<VerifyOtpResponse> verifyOtp(String phone, String otp) async {
    try {
      final request = VerifyOtpRequest(phone: phone, otp: otp);
      return await _apiService.verifyOtp(request);
    } catch (e) {
      rethrow;
    }
  }

  Future<SendOtpResponse> resendOtp(String phone) async {
    try {
      final request = SendOtpRequest(phone: phone);
      return await _apiService.resendOtp(request);
    } catch (e) {
      rethrow;
    }
  }

  Future<User> getProfile() async {
    try {
      return await _apiService.getProfile();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      await _apiService.logout();
    } catch (e) {
      rethrow;
    }
  }
}
