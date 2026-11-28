import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_dimensions.dart';
import '../../core/widgets/card/pre_approved_badge.dart';
import 'onboarding_data.dart';
import 'onboarding_styles.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onGetStarted;

  const OnboardingScreen({super.key, required this.onGetStarted});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  int currentIndex = 0;

  late AnimationController _controller;

  bool _showingIncoming = false;
  bool _isAnimating = false;

  // Get onboarding content from separate data file
  final onboardingData = OnboardingData.slides;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // 3D page transition
  Future<void> changePage(int index) async {
    if (_isAnimating ||
        index < 0 ||
        index >= onboardingData.length ||
        index == currentIndex) {
      return;
    }

    setState(() {
      _isAnimating = true;
      _showingIncoming = false;
    });

    // Rotate current page away
    await _controller.forward(from: 0);

    if (!mounted) return;

    setState(() {
      currentIndex = index;
      _showingIncoming = true;
    });

    // Start incoming page at -90 degrees
    _controller.value = 1;

    // Rotate incoming page into position
    await _controller.reverse();

    if (!mounted) return;

    setState(() {
      _showingIncoming = false;
      _isAnimating = false;
    });
  }

  void handleNext() {
    if (currentIndex == onboardingData.length - 1) {
      widget.onGetStarted();
    } else {
      changePage(currentIndex + 1);
    }
  }

  void handleSkip() {
    widget.onGetStarted();
  }

  // Build 3D rotating slide
  Widget buildAnimatedSlide() {
    final slide = onboardingData[currentIndex];
    final titleLines = slide['title']!.split('\n');

    final titleStyle = OnboardingStyles.titleTextStyle(context);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final value = _controller.value;

        final angle = _showingIncoming
            ? -math.pi / 2 * value
            : math.pi / 2 * value;

        final opacity = (1 - value).clamp(0.0, 1.0);

        final matrix = Matrix4.identity()
          ..setEntry(3, 2, 0.0015)
          ..rotateY(angle);

        return Opacity(
          opacity: opacity,
          child: Transform(
            alignment: Alignment.center,
            transform: matrix,
            child: child,
          ),
        );
      },

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 3D illustration
          Image.asset(
            slide['image']!,
            width: double.infinity,
            height: AppDimensions.height(context, slide['imageHeight']),
            fit: BoxFit.contain,
          ),

          // Pre-approved badge (touches image widget bottom)
          Transform.translate(
            offset: Offset(0, slide['badgeTopMargin'] as double),
            child: Center(child: PreApprovedBadge(title: slide['badgeTitle'])),
          ),

          // Heading - adjustable position for each slide
          Transform.translate(
            offset: Offset(0, slide['badgeToTitleMargin'] as double),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: AppDimensions.width(context, 40),
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: Text(
                        titleLines.first,
                        textAlign: TextAlign.start,
                        style: titleStyle,
                      ),
                    ),
                  ),

                  if (titleLines.length > 1)
                    Padding(
                      padding: EdgeInsets.only(
                        left: AppDimensions.width(
                          context,
                          OnboardingStyles.titleLeftMargins[currentIndex],
                        ),
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        child: Text(
                          titleLines.skip(1).join('\n'),
                          textAlign: TextAlign.center,
                          style: titleStyle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Description - adjustable position for each slide

          // Description - equal left margin for all slides
          Transform.translate(
            offset: Offset(0, slide['descriptionTopMargin'] as double),
            child: Padding(
              padding: EdgeInsets.only(left: AppDimensions.width(context, 20)),
              child: Text(
                slide['description']!,
                style: OnboardingStyles.descriptionTextStyle(context),
              ),
            ),
          ),

          SizedBox(
            height: AppDimensions.height(
              context,
              (slide['descriptionBottomMargin'] as num)
                  .clamp(0, double.infinity)
                  .toDouble(),
            ),
          ),
        ],
      ),
    );
  }

  // Custom animated pagination dots
  Widget buildPagination() {
    return Row(
      children: List.generate(onboardingData.length, (index) {
        final isActive = currentIndex == index;

        return GestureDetector(
          onTap: () => changePage(index),
          behavior: HitTestBehavior.opaque,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            margin: EdgeInsets.only(right: AppDimensions.width(context, 13)),
            width: AppDimensions.width(context, isActive ? 59 : 17),
            height: AppDimensions.height(context, 17),
            decoration: OnboardingStyles.paginationDecoration(
              context: context,
              isActive: isActive,
            ),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: OnboardingStyles.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: OnboardingStyles.headerPadding(context),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // App icon
                  Container(
                    width: AppDimensions.width(context, 30),
                    height: AppDimensions.height(context, 30),
                    decoration: OnboardingStyles.headerIconDecoration(context),
                    child: Icon(
                      Icons.account_balance_outlined,
                      color: Colors.white,
                      size: AppDimensions.fontSize(context, 20),
                    ),
                  ),

                  // Skip button
                  TextButton(
                    onPressed: handleSkip,
                    child: Text(
                      'Skip',
                      style: OnboardingStyles.skipTextStyle(context),
                    ),
                  ),
                ],
              ),
            ),

            // Main content
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal: AppDimensions.width(context, 5),
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Animated onboarding slide
                          Center(child: buildAnimatedSlide()),

                          // Pagination
                          SizedBox(
                            height: AppDimensions.height(context, 50),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: buildPagination(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Fixed bottom button
            Padding(
              padding: OnboardingStyles.bottomButtonPadding(
                context,
                screenHeight,
              ),
              child: SizedBox(
                width: double.infinity,
                height: AppDimensions.height(context, 50),
                child: FilledButton(
                  onPressed: handleNext,
                  style: OnboardingStyles.nextButtonStyle(context),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        currentIndex == onboardingData.length - 1
                            ? 'Get Started'
                            : 'Next',
                        style: OnboardingStyles.nextButtonTextStyle(context),
                      ),
                      if (currentIndex != onboardingData.length - 1) ...[
                        SizedBox(width: AppDimensions.width(context, 10)),
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: AppDimensions.fontSize(context, 25),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
