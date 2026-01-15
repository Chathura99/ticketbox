import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../config/theme/app_theme.dart';
import '../providers/otp_provider.dart';

class OtpVerificationScreen extends ConsumerStatefulWidget {

  const OtpVerificationScreen({super.key, this.phone});
  final String? phone;

  @override
  ConsumerState<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends ConsumerState<OtpVerificationScreen> {
  late List<TextEditingController> _otpControllers;
  final int otpLength = 6;

  @override
  void initState() {
    super.initState();
    _otpControllers =
        List.generate(otpLength, (_) => TextEditingController());

    // Send OTP when screen loads
    if (widget.phone != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(otpProvider.notifier).sendOtp(widget.phone!);
      });
    }
  }

  @override
  void dispose() {
    for (final controller in _otpControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  String _getOtp() => _otpControllers.map((c) => c.text).join();

  void _handleVerifyOtp() {
    final otp = _getOtp();
    if (otp.length != otpLength) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter complete OTP')),
      );
      return;
    }

    ref.read(otpProvider.notifier).verifyOtp(otp).then((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('OTP verified successfully')),
      );
      // Navigate to home or next screen
    }).catchError((e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Verification failed: $e')),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final otpState = ref.watch(otpProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 32),
                // Icon
                Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle_outline,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 24),
                // Header
                Text(
                  'Verify code',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Enter the code. No cold feet allowed.\nA code has been sent to\n${widget.phone ?? '+94 71 556 7888'} via SMS',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 40),
                // OTP Input Fields
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    otpLength,
                    (index) => _OtpInputField(
                      controller: _otpControllers[index],
                      onChanged: (value) {
                        if (value.isNotEmpty && index < otpLength - 1) {
                          FocusScope.of(context).nextFocus();
                        }
                        if (value.isEmpty && index > 0) {
                          FocusScope.of(context).previousFocus();
                        }
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                // Verify Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed:
                        otpState.isVerifying ? null : _handleVerifyOtp,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: otpState.isVerifying
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(Colors.white),
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            'Verify',
                            style:
                                Theme.of(context).textTheme.headlineSmall?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                          ),
                  ),
                ),
                const SizedBox(height: 16),
                // Resend OTP
                if (otpState.resendCountdown > 0)
                  Text(
                    'Resend OTP in ${otpState.resendCountdown}s',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.textSecondary,
                        ),
                  )
                else
                  TextButton(
                    onPressed: () {
                      if (widget.phone != null) {
                        ref.read(otpProvider.notifier).resendOtp();
                      }
                    },
                    child: Text(
                      'Resend OTP code ( 0:30 )',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                const SizedBox(height: 40),
                // Numpad
                _NumpadWidget(
                  onNumberTap: (number) {
                    // Find first empty field and fill it
                    for (final controller in _otpControllers) {
                      if (controller.text.isEmpty) {
                        controller.text = number;
                        break;
                      }
                    }
                  },
                  onBackspaceTap: () {
                    // Find last filled field and clear it
                    for (var i = _otpControllers.length - 1; i >= 0; i--) {
                      if (_otpControllers[i].text.isNotEmpty) {
                        _otpControllers[i].clear();
                        break;
                      }
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OtpInputField extends StatefulWidget {

  const _OtpInputField({
    required this.controller,
    required this.onChanged,
  });
  final TextEditingController controller;
  final Function(String) onChanged;

  @override
  State<_OtpInputField> createState() => _OtpInputFieldState();
}

class _OtpInputFieldState extends State<_OtpInputField> {
  @override
  Widget build(BuildContext context) => SizedBox(
      width: 50,
      height: 60,
      child: TextField(
        controller: widget.controller,
        onChanged: widget.onChanged,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        decoration: InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: AppTheme.primaryColor,
              width: 2,
            ),
          ),
          filled: true,
          fillColor: Colors.grey.shade100,
        ),
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
      ),
    );
}

class _NumpadWidget extends StatelessWidget {

  const _NumpadWidget({
    required this.onNumberTap,
    required this.onBackspaceTap,
  });
  final Function(String) onNumberTap;
  final VoidCallback onBackspaceTap;

  @override
  Widget build(BuildContext context) => Column(
      children: [
        for (int i = 0; i < 3; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (int j = 0; j < 3; j++)
                  _NumpadButton(
                    number: '${i * 3 + j + 1}',
                    onTap: () => onNumberTap('${i * 3 + j + 1}'),
                  ),
              ],
            ),
          ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(width: 80),
            _NumpadButton(
              number: '0',
              onTap: () => onNumberTap('0'),
            ),
            _NumpadButton(
              number: '⌫',
              onTap: onBackspaceTap,
              isBackspace: true,
            ),
          ],
        ),
      ],
    );
}

class _NumpadButton extends StatelessWidget {

  const _NumpadButton({
    required this.number,
    required this.onTap,
    this.isBackspace = false,
  });
  final String number;
  final VoidCallback onTap;
  final bool isBackspace;

  @override
  Widget build(BuildContext context) => SizedBox(
      width: 80,
      height: 56,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                number,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isBackspace ? Colors.grey : null,
                    ),
              ),
            ),
          ),
        ),
      ),
    );
}
