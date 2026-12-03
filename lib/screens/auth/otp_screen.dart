import 'dart:async';

import 'package:flutter/material.dart' as fm;
import 'package:material_ui/material_ui.dart';
import 'package:pinput/pinput.dart';

import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../core/helper/otp_sms_autofill.dart';
import '../../core/routes/app_routes.dart';
import '../../core/widgets/auth_header.dart';
import '../../repositories/auth_repository.dart';
import 'styles/auth_text_styles.dart';
import 'styles/otp_styles.dart';
import '../../core/widgets/app_button.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({
    super.key,
    required this.mobileNumber,
    this.dialCode = '+91',
  });

  final String mobileNumber;
  final String dialCode;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const int _otpLength = 5;

  final _otpController = TextEditingController();
  final _authRepository = AuthRepository();
  StreamSubscription<String>? _otpCodeSubscription;
  Timer? _timer;
  int _seconds = 28;
  bool _isVerifying = false;
  bool _isResending = false;

  @override
  void initState() {
    super.initState();
    _otpCodeSubscription = OtpSmsAutofill.instance.codes.listen(_applyOtpCode);
    final receivedCode = OtpSmsAutofill.instance.latestCode;
    if (receivedCode != null) _applyOtpCode(receivedCode);
    _startTimer();
  }

  void _applyOtpCode(String code) {
    final otp = code.replaceAll(RegExp(r'\D'), '');
    if (otp.length != _otpLength || !mounted) return;

    _otpController.value = TextEditingValue(
      text: otp,
      selection: TextSelection.collapsed(offset: otp.length),
    );
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _seconds = 28);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds <= 1) {
        timer.cancel();
        setState(() => _seconds = 0);
      } else {
        setState(() => _seconds--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    unawaited(_otpCodeSubscription?.cancel());
    unawaited(OtpSmsAutofill.instance.stopListening());
    _otpController.dispose();
    super.dispose();
  }

  String get _maskedMobile {
    final digits = widget.mobileNumber.replaceAll(RegExp(r'\D'), '');
    final lastFour = digits.length >= 4
        ? digits.substring(digits.length - 4)
        : digits;
    return '${widget.dialCode}  • • • • •  $lastFour';
  }

  Future<void> _verifyOtp() async {
    if (_otpController.text.length != _otpLength) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter the 5-digit OTP')),
      );
      return;
    }

    setState(() => _isVerifying = true);
    try {
      final response = await _authRepository.verifyOtpResponse(
        phoneNumber: widget.mobileNumber,
        otp: _otpController.text,
      );
      if (!mounted) return;

      final rawLoanStatus = response['loan_status'];
      final loanStatus = rawLoanStatus is Map
          ? Map<String, dynamic>.from(rawLoanStatus)
          : null;
      final destination = AppRoutes.destinationForLoanStatus(loanStatus);
      Navigator.pushNamedAndRemoveUntil(context, destination, (route) => false);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.toString())));
    } finally {
      if (mounted) setState(() => _isVerifying = false);
    }
  }

  Future<void> _resendOtp() async {
    setState(() => _isResending = true);
    try {
      final sent = await _authRepository.sendOtp(widget.mobileNumber);
      if (!mounted) return;
      if (!sent) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not resend OTP. Please try again.'),
          ),
        );
        return;
      }
      _startTimer();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('A new OTP has been sent.')));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.toString())));
    } finally {
      if (mounted) setState(() => _isResending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: OtpStyles.pagePadding,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - 42,
              ),
              child: Column(
                children: [
                  const AuthHeader(showRegisteredLabel: true),
                  const SizedBox(height: 34),
                  Image.asset(
                    AppAssets.otpImage,
                    height: OtpStyles.illustrationHeight,
                    width: double.infinity,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Verify Your Mobile Number',
                    textAlign: TextAlign.center,
                    style: AuthTextStyles.otpTitle,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Enter the 5-digit OTP sent to your registered\\nmobile number to proceed securely.',
                    textAlign: TextAlign.center,
                    style: AuthTextStyles.pageSubtitle,
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 17,
                      vertical: 11,
                    ),
                    decoration: OtpStyles.maskedNumberDecoration,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.phone_iphone,
                          color: AppColors.blueChinta,
                          size: 19,
                        ),
                        const SizedBox(width: 9),
                        Text(_maskedMobile, style: AuthTextStyles.maskedNumber),
                        const SizedBox(width: 9),
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: const Text(
                            'Edit',
                            style: TextStyle(
                              color: AppColors.blueChinta,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 38),
                  fm.Localizations(
                    locale: const fm.Locale('en', 'US'),
                    delegates: const [
                      fm.DefaultMaterialLocalizations.delegate,
                      fm.DefaultWidgetsLocalizations.delegate,
                    ],
                    child: fm.Material(
                      color: Colors.transparent,
                      child: Pinput(
                        length: _otpLength,
                        controller: _otpController,
                        keyboardType: TextInputType.number,
                        autofillHints: const [AutofillHints.oneTimeCode],
                        defaultPinTheme: OtpStyles.pinTheme,
                        focusedPinTheme: OtpStyles.focusedPinTheme,
                        submittedPinTheme: OtpStyles.submittedPinTheme,
                        showCursor: true,
                        onChanged: (_) => setState(() {}),
                        onCompleted: (_) {},
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Didn’t receive code? ',
                        style: AuthTextStyles.bodySmall,
                      ),
                      TextButton(
                        onPressed: _seconds == 0 && !_isResending
                            ? _resendOtp
                            : null,
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.blueChinta,
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                        ),
                        child: Text(
                          'Resend OTP',
                          style: TextStyle(
                            color: _seconds == 0
                                ? AppColors.blueChinta
                                : AppColors.secondaryText,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      if (_seconds > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: OtpStyles.countdownDecoration,
                          child: Text(
                            'in ${_seconds}s',
                            style: const TextStyle(
                              color: AppColors.primaryText,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  AppButton(
                    label: 'Verify & Continue',
                    onPressed:
                        _otpController.text.length == _otpLength &&
                            !_isVerifying
                        ? _verifyOtp
                        : null,
                    isLoading: _isVerifying,
                    showArrow: true,
                    minimumHeight: OtpStyles.buttonHeight,
                    fontSize: 12,
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.verified_rounded,
                        color: AppColors.blueChinta,
                        size: 18,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Your data is strictly encrypted and protected by RBI guidelines',
                          style: AuthTextStyles.securityNote,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
