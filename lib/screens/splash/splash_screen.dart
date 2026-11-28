import 'dart:async';
import 'dart:developer' as developer;

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';
import '../../core/network/api_client.dart';
import '../../core/routes/app_routes.dart';
import '../../repositories/loan_repository.dart';
import '../loan_type/loan_type_screen.dart';
import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.tagline = '30+ YEARS OF EXCELLENCE', // Change to '30+ YEARS OF EXPERIENCE' if preferred
  });

  final String tagline;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  final LoanRepository _loanRepository = LoanRepository();

  late final AnimationController _logoController;
  late final Animation<double> _logoFadeAnimation;
  late final Animation<double> _logoScaleAnimation;

  Timer? _typingTimer;
  Timer? _cursorTimer;
  Timer? _navigationTimer;

  String _visibleText = '';
  int _charIndex = 0;
  bool _showCursor = true;

  @override
  void initState() {
    super.initState();

    // 1. Subtle entrance animation for the center logo
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _logoFadeAnimation = CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeOut,
    );
    _logoScaleAnimation = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeOutBack),
    );
    _logoController.forward();

    // 2. Blinking typewriter cursor
    _cursorTimer = Timer.periodic(const Duration(milliseconds: 420), (_) {
      if (!mounted) return;
      setState(() {
        _showCursor = !_showCursor;
      });
    });

    // 3. Start typing effect shortly after logo appears
    Future<void>.delayed(const Duration(milliseconds: 250), _startTypewriter);
  }

  void _startTypewriter() {
    _typingTimer = Timer.periodic(const Duration(milliseconds: 65), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      if (_charIndex < widget.tagline.length) {
        setState(() {
          _charIndex++;
          _visibleText = widget.tagline.substring(0, _charIndex);
        });
      } else {
        timer.cancel();
        // Hold completed text briefly before navigating
        _navigationTimer = Timer(
          const Duration(milliseconds: 900),
          _navigateNext,
        );
      }
    });
  }

  void _navigateNext() {
    unawaited(_resolveNavigation());
  }

  Future<void> _resolveNavigation() async {
    if (!mounted) return;

    try {
      final preferences = await SharedPreferences.getInstance();
      final phoneNumber = preferences.getString('phoneNo') ?? '';
      if (phoneNumber.isEmpty) {
        debugPrint('[SPLASH] LoanStatus skipped: no saved phoneNo.');
        _showWelcome();
        return;
      }

      debugPrint('[SPLASH] Fetching LoanStatus using saved phoneNo.');
      ApiClient.instance.setTokens(
        accessToken: preferences.getString('accessToken') ?? '',
        refreshToken: preferences.getString('refreshToken') ?? '',
      );

      final loanStatus = await _loanRepository.fetchLoanStatus(
        phoneNumber: phoneNumber,
      );
      if (!mounted) return;
      final destination = loanStatus == null
          ? null
          : AppRoutes.destinationForLoanStatus(loanStatus);
      if (destination == null) {
        _showWelcome();
      } else {
        Navigator.of(context).pushReplacementNamed(destination);
      }
    } catch (error) {
      developer.log(
        'LoanStatus lookup failed; opening welcome screen',
        name: 'SPLASH',
        error: error.runtimeType,
      );
      if (mounted) _showWelcome();
    }
  }

  void _showWelcome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (onboardingContext) => OnboardingScreen(
          onGetStarted: () {
            Navigator.of(onboardingContext).pushReplacement(
              MaterialPageRoute<void>(builder: (_) => const LoanTypeScreen()),
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _logoController.dispose();
    _typingTimer?.cancel();
    _cursorTimer?.cancel();
    _navigationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double w(double value) => AppDimensions.width(context, value);
    double h(double value) => AppDimensions.height(context, value);
    final horizontalPadding = w(12);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final logoWidth = (constraints.maxWidth - horizontalPadding * 2)
                .clamp(0.0, w(400));

            return Column(
              children: [
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                      ),
                      child: FadeTransition(
                        opacity: _logoFadeAnimation,
                        child: ScaleTransition(
                          scale: _logoScaleAnimation,
                          child: Image.asset(
                            AppAssets.splashLogo,
                            width: logoWidth,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) =>
                                const Center(
                                  child: Text('Unable to load logo'),
                                ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: horizontalPadding,
                    right: horizontalPadding,
                    bottom: h(80),
                  ),
                  child: SizedBox(
                    height: h(28),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            _visibleText,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: AppFonts.family,
                              fontSize: AppDimensions.fontSize(context, 15.5),
                              fontWeight: FontWeight.w800,
                              color: AppColors.blueChinta,
                              letterSpacing: w(1.1),
                            ),
                          ),
                        ),
                        AnimatedOpacity(
                          opacity: _showCursor ? 1.0 : 0.0,
                          duration: const Duration(milliseconds: 120),
                          child: Container(
                            width: w(2.2),
                            height: h(18),
                            margin: EdgeInsets.only(left: w(3)),
                            color: AppColors.blueChinta,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
