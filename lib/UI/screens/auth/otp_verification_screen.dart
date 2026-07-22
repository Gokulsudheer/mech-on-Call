import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../Infra/api/repositories/auth_repository.dart';
import '../../../Core/theme/app_colors.dart';
import '../../../Core/theme/app_radius.dart';
import '../../../Core/theme/app_spacing.dart';
import '../../../Core/theme/app_text_styles.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key, this.phoneNumber});

  final String? phoneNumber;

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  static const int _otpLength = 6;
  static const int _resendSeconds = 30;

  final List<TextEditingController> _controllers =
      List.generate(_otpLength, (_) => TextEditingController());
  final List<FocusNode> _focusNodes =
      List.generate(_otpLength, (_) => FocusNode());

  int _secondsRemaining = _resendSeconds;
  Timer? _timer;
  bool _canResend = false;
  bool _isLoading = false;
  String? _verificationId;

  @override
  void initState() {
    super.initState();
    _startTimer();
    _sendOtp();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final n in _focusNodes) {
      n.dispose();
    }
    super.dispose();
  }

  void _startTimer() {
    _secondsRemaining = _resendSeconds;
    _canResend = false;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        setState(() {
          _canResend = true;
        });
        timer.cancel();
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  Future<void> _sendOtp() async {
    final phoneNumber = widget.phoneNumber;
    if (phoneNumber == null || phoneNumber.isEmpty) return;

    try {
      await AuthRepository.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        onCompleted: (credential) async {
          if (credential.smsCode != null && mounted) {
            await AuthRepository.verifySmsCode(
              verificationId: _verificationId ?? '',
              smsCode: credential.smsCode!,
            );
            if (mounted) context.go('/home');
          }
        },
        onFailed: (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(_getPhoneErrorMessage(e)),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        onCodeSent: (verificationId, _) {
          _verificationId = verificationId;
        },
        onTimeout: (verificationId) {
          _verificationId = verificationId;
          setState(() => _canResend = true);
        },
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to send OTP. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  String _getPhoneErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-phone-number':
        return 'Invalid phone number.';
      case 'too-many-requests':
        return 'Too many requests. Try again later.';
      case 'quota-exceeded':
        return 'SMS quota exceeded. Try again later.';
      default:
        return 'Phone verification failed. Please try again.';
    }
  }

  void _onOtpChanged(int index, String value) {
    if (value.length == 1 && index < _otpLength - 1) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    if (_controllers.every((c) => c.text.length == 1)) {
      FocusScope.of(context).unfocus();
      _onVerify();
    }
  }

  void _onKeyPress(int index, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.backspace &&
        _controllers[index].text.isEmpty &&
        index > 0) {
      _controllers[index - 1].clear();
      _focusNodes[index - 1].requestFocus();
    }
  }

  String get _otpCode => _controllers.map((c) => c.text).join();

  bool get _isOtpComplete => _otpCode.length == _otpLength;

  Future<void> _onVerify() async {
    if (!_isOtpComplete || _verificationId == null) return;

    setState(() => _isLoading = true);

    try {
      await AuthRepository.verifySmsCode(
        verificationId: _verificationId!,
        smsCode: _otpCode,
      );
      if (mounted) {
        context.go('/home');
      }
    } on Exception catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_getVerifyErrorMessage(e)),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _getVerifyErrorMessage(Exception e) {
    final message = e.toString();
    if (message.contains('invalid-verification-code')) {
      return 'Invalid OTP. Please check and try again.';
    }
    if (message.contains('session-expired')) {
      return 'Session expired. Please resend OTP.';
    }
    return 'Verification failed. Please try again.';
  }

  void _onResend() {
    if (!_canResend) return;
    for (final c in _controllers) {
      c.clear();
    }
    _verificationId = null;
    _startTimer();
    _sendOtp();
  }

  void _onChangePhone() {
    context.go('/signup');
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final horizontalPadding =
        screenWidth > 600 ? AppSpacing.xxxl : AppSpacing.xl;
    final otpBoxSize = screenWidth > 600 ? 64.0 : 52.0;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go('/login'),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Column(
            children: [
              const SizedBox(height: AppSpacing.lg),
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer,
                  borderRadius: BorderRadius.circular(AppRadius.xl),
                ),
                child: const Icon(
                  Icons.directions_car_filled_rounded,
                  size: 48,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              Text(
                'Verify Mobile Number',
                style: AppTextStyles.headlineMedium.copyWith(
                  color: AppColors.onBackground,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Enter the 6-digit code sent to your mobile number.',
                style: AppTextStyles.bodyLarge.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xxxl),
              _OtpInputRow(
                controllers: _controllers,
                focusNodes: _focusNodes,
                boxSize: otpBoxSize,
                onChanged: _onOtpChanged,
                onKeyPress: _onKeyPress,
              ),
              const SizedBox(height: AppSpacing.xxl),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: (_isOtpComplete && !_isLoading && _verificationId != null)
                      ? _onVerify
                      : null,
                  child: _isLoading
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Verify'),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              _ResendWidget(
                secondsRemaining: _secondsRemaining,
                canResend: _canResend,
                onResend: _onResend,
              ),
              const SizedBox(height: AppSpacing.lg),
              TextButton(
                onPressed: _onChangePhone,
                child: Text(
                  'Change Phone Number',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        ),
      ),
    );
  }
}

class _OtpInputRow extends StatelessWidget {
  const _OtpInputRow({
    required this.controllers,
    required this.focusNodes,
    required this.boxSize,
    required this.onChanged,
    required this.onKeyPress,
  });

  final List<TextEditingController> controllers;
  final List<FocusNode> focusNodes;
  final double boxSize;
  final void Function(int index, String value) onChanged;
  final void Function(int index, KeyEvent event) onKeyPress;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(6, (index) {
        return Container(
          width: boxSize,
          height: boxSize,
          margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          child: KeyboardListener(
            focusNode: FocusNode(),
            onKeyEvent: (event) => onKeyPress(index, event),
            child: TextFormField(
              controller: controllers[index],
              focusNode: focusNodes[index],
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              maxLength: 1,
              style: AppTextStyles.headlineMedium.copyWith(
                color: AppColors.onBackground,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: InputDecoration(
                counterText: '',
                contentPadding: EdgeInsets.zero,
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  borderSide: const BorderSide(
                    color: AppColors.outlineVariant,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  borderSide: const BorderSide(
                    color: AppColors.outlineVariant,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  borderSide: const BorderSide(
                    color: AppColors.primary,
                    width: 2,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  borderSide: const BorderSide(
                    color: AppColors.error,
                  ),
                ),
              ),
              onChanged: (value) => onChanged(index, value),
            ),
          ),
        );
      }),
    );
  }
}

class _ResendWidget extends StatelessWidget {
  const _ResendWidget({
    required this.secondsRemaining,
    required this.canResend,
    required this.onResend,
  });

  final int secondsRemaining;
  final bool canResend;
  final VoidCallback onResend;

  @override
  Widget build(BuildContext context) {
    if (canResend) {
      return GestureDetector(
        onTap: onResend,
        child: Text(
          'Resend Code',
          style: AppTextStyles.titleMedium.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Resend OTP in ',
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
        Text(
          '${secondsRemaining}s',
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
