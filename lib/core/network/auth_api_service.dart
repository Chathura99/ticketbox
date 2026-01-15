import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/auth_models.dart';

part 'auth_api_service.g.dart';

@RestApi()
abstract class AuthApiService {
  factory AuthApiService(Dio dio, {String baseUrl}) = _AuthApiService;

  @POST('/auth/login')
  Future<LoginResponse> login(@Body() LoginRequest request);

  @POST('/auth/social-login')
  Future<LoginResponse> socialLogin(@Body() SocialLoginRequest request);

  @POST('/auth/send-otp')
  Future<SendOtpResponse> sendOtp(@Body() SendOtpRequest request);

  @POST('/auth/verify-otp')
  Future<VerifyOtpResponse> verifyOtp(@Body() VerifyOtpRequest request);

  @POST('/auth/resend-otp')
  Future<SendOtpResponse> resendOtp(@Body() SendOtpRequest request);

  @GET('/user/profile')
  Future<User> getProfile();

  @POST('/auth/logout')
  Future<void> logout();
}
