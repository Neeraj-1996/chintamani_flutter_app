import 'package:country_code_picker/country_code_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/auth_header.dart';
import 'otp_screen.dart';
import 'styles/auth_text_styles.dart';
import 'styles/login_styles.dart';
import '../../core/constants/app_assets.dart';
import '../../core/widgets/app_button.dart';
import '../../core/routes/app_routes.dart';
import '../../repositories/auth_repository.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _mobileController = TextEditingController();
  final _authRepository = AuthRepository();
  bool _acceptedTerms = false;
  bool _isSendingOtp = false;
  String _dialCode = '+91';

  bool get _canGetOtp =>
      RegExp(r'^\d{10}$').hasMatch(_mobileController.text.trim()) &&
      _acceptedTerms &&
      !_isSendingOtp;

  @override
  void dispose() {
    _mobileController.dispose();
    super.dispose();
  }

  Future<void> _getOtp() async {
    final mobile = _mobileController.text.trim();
    if (!RegExp(r'^\d{10}$').hasMatch(mobile)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid 10-digit mobile number'),
        ),
      );
      return;
    }
    if (!_acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please accept Terms & Conditions to continue'),
        ),
      );
      return;
    }
    setState(() => _isSendingOtp = true);
    try {
      final sent = await _authRepository.sendOtp(mobile);
      if (!mounted) return;
      if (!sent) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not send OTP. Please try again.'),
          ),
        );
        return;
      }
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => OtpScreen(mobileNumber: mobile, dialCode: _dialCode),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.toString())));
    } finally {
      if (mounted) setState(() => _isSendingOtp = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: LoginStyles.pagePadding,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - 42,
              ),
              child: Column(
                children: [
                  const AuthHeader(),
                  const SizedBox(height: 20),
                  Image.asset(
                    AppAssets.loginImage,
                    height: LoginStyles.illustrationHeight,
                    width: double.infinity,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'Welcome to Your Financial Journey',
                    textAlign: TextAlign.center,
                    style: AuthTextStyles.pageTitle,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Apply for a Personal Loan or Loan Against Property with a simple, secure digital process.',
                    textAlign: TextAlign.center,
                    style: AuthTextStyles.pageSubtitle,
                  ),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Mobile Number', style: AuthTextStyles.fieldLabel),
                      TrustedBadge(),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Container(
                    height: LoginStyles.inputHeight,
                    decoration: LoginStyles.mobileInputContainer,
                    child: Row(
                      children: [
                        SizedBox(
                          width: 110,
                          child: CountryCodePicker(
                            onChanged: (code) {
                              setState(() {
                                _dialCode = code.dialCode ?? '+91';
                              });
                            },
                            initialSelection: 'IN',
                            favorite: const ['+91'],
                            showFlag: true,
                            showCountryOnly: false,
                            showOnlyCountryWhenClosed: false,
                            showDropDownButton: false,
                            showFlagMain: true,
                            showFlagDialog: true,
                            alignLeft: true,
                            padding: EdgeInsets.zero,
                            textStyle: AuthTextStyles.countryCode,
                            dialogSize: const Size(200, 200),
                          ),
                        ),

                        Container(
                          width: 1,
                          height: 30,
                          color: AppColors.borderColor,
                        ),

                        Expanded(
                          child: TextField(
                            controller: _mobileController,
                            keyboardType: TextInputType.phone,
                            maxLength: 10,
                            onChanged: (_) => setState(() {}),
                            style: AuthTextStyles.inputText,
                            decoration: LoginStyles.mobileInputDecoration
                                .copyWith(
                                  counterText: '',
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 14,
                                  ),
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 25,
                        height: 25,
                        child: Checkbox(
                          value: _acceptedTerms,
                          activeColor: AppColors.blueChinta,
                          side: const BorderSide(
                            color: AppColors.badgeBackground,
                            width: 1.5,
                          ),
                          shape: LoginStyles.checkboxShape,
                          onChanged: (value) =>
                              setState(() => _acceptedTerms = value ?? false),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Wrap(
                          children: [
                            const Text(
                              'I agree to the ',
                              style: AuthTextStyles.bodySmall,
                            ),
                            _link(
                              'Terms & Conditions',
                              AppRoutes.termsAndConditions,
                            ),
                            const Text(
                              ' and ',
                              style: AuthTextStyles.bodySmall,
                            ),
                            _link('Privacy Policy', AppRoutes.privacyPolicy),
                            const Text('.', style: AuthTextStyles.bodySmall),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  AppButton(
                    label: 'Get OTP',
                    onPressed: _canGetOtp ? _getOtp : null,
                    isLoading: _isSendingOtp,
                    showArrow: true,
                    minimumHeight: LoginStyles.buttonHeight,
                    fontSize: 18,
                  ),
                  const SizedBox(height: 24),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.verified_user_rounded,
                        color: AppColors.blueChinta,
                        size: 18,
                      ),
                      SizedBox(width: 9),
                      Flexible(
                        child: Text(
                          'Your information is safe and secure.',
                          style: AuthTextStyles.bodySmall,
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

  Widget _link(String text, String routeName) => GestureDetector(
    onTap: () {
      Navigator.of(context).pushNamed(routeName);
    },
    child: Text(text, style: AuthTextStyles.link),
  );
}
