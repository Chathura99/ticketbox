import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/repositories/auth_repository.dart';

class OtpState {

  OtpState({
    this.isLoading = false,
    this.phone,
    this.otpSent = false,
    this.isVerifying = false,
    this.verified = false,
    this.error,
    this.resendCountdown = 0,
  });
  final bool isLoading;
  final String? phone;
  final bool otpSent;
  final bool isVerifying;
  final bool verified;
  final String? error;
  final int resendCountdown;

  OtpState copyWith({
    bool? isLoading,
    String? phone,
    bool? otpSent,
    bool? isVerifying,
    bool? verified,
    String? error,
    int? resendCountdown,
  }) => OtpState(
      isLoading: isLoading ?? this.isLoading,
      phone: phone ?? this.phone,
      otpSent: otpSent ?? this.otpSent,
      isVerifying: isVerifying ?? this.isVerifying,
      verified: verified ?? this.verified,
      error: error ?? this.error,
      resendCountdown: resendCountdown ?? this.resendCountdown,
    );

  OtpState clearError() => copyWith(error: null);
}

class OtpNotifier extends StateNotifier<OtpState> {

  OtpNotifier(this._authRepository) : super(OtpState());
  final AuthRepository _authRepository;

  Future<void> sendOtp(String phone) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await _authRepository.sendOtp(phone);
      state = state.copyWith(
        isLoading: false,
        phone: phone,
        otpSent: response.success,
        resendCountdown: 30,
      );
      _startCountdown();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      rethrow;
    }
  }

  Future<void> verifyOtp(String otp) async {
    if (state.phone == null) {
      state = state.copyWith(error: 'Phone number not set');
      return;
    }

    state = state.copyWith(isVerifying: true, error: null);
    try {
      final response = await _authRepository.verifyOtp(state.phone!, otp);
      state = state.copyWith(
        isVerifying: false,
        verified: response.verified,
      );
    } catch (e) {
      state = state.copyWith(
        isVerifying: false,
        error: e.toString(),
      );
      rethrow;
    }
  }

  Future<void> resendOtp() async {
    if (state.phone == null) {
      state = state.copyWith(error: 'Phone number not set');
      return;
    }

    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await _authRepository.resendOtp(state.phone!);
      state = state.copyWith(
        isLoading: false,
        otpSent: response.success,
        resendCountdown: 30,
      );
      _startCountdown();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      rethrow;
    }
  }

  void _startCountdown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (state.resendCountdown > 0) {
        state = state.copyWith(resendCountdown: state.resendCountdown - 1);
        _startCountdown();
      }
    });
  }

  void reset() {
    state = OtpState();
  }
}

final otpProvider = StateNotifierProvider<OtpNotifier, OtpState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return OtpNotifier(authRepository);
});
