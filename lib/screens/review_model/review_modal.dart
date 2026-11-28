import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_dimensions.dart';
import '../../core/network/api_exception.dart';
import '../../repositories/review_repository.dart';
import 'review_model.dart';
import 'review_styles.dart';

// ============================================================================
// MAIN BOTTOM SHEET MODAL
// ============================================================================
class ReviewModal extends StatefulWidget {
  const ReviewModal({super.key, this.onClose, this.repository});

  final VoidCallback? onClose;
  final ReviewRepository? repository;

  /// Helper to present the Exit Feedback Bottom Sheet from any screen
  static Future<void> show(
    BuildContext context, {
    VoidCallback? onClose,
    ReviewRepository? repository,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ReviewModal(onClose: onClose, repository: repository),
    );
  }

  @override
  State<ReviewModal> createState() => _ReviewModalState();
}

class _ReviewModalState extends State<ReviewModal> {
  final TextEditingController _otherMsgController = TextEditingController();
  late final ReviewRepository _reviewRepository;

  List<ReviewReasonItem> _reasons = const [];
  ReviewReasonItem? _selectedReason;

  bool _isLoadingReasons = true;
  bool _isSubmitting = false;
  bool _isSubmittedSuccess = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _reviewRepository = widget.repository ?? ReviewRepository();
    _fetchReasonsFromApi();
  }

  @override
  void dispose() {
    _otherMsgController.dispose();
    super.dispose();
  }

  // ==================== GET /api/getReason ====================
  Future<void> _fetchReasonsFromApi() async {
    setState(() {
      _isLoadingReasons = true;
      _errorMessage = null;
    });

    try {
      final reasons = await _reviewRepository.fetchReasons();
      if (!mounted) return;
      setState(() {
        _reasons = reasons;
        _isLoadingReasons = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _reasons = const [];
        _isLoadingReasons = false;
        _errorMessage = error.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  // ==================== POST /api/reason ====================
  Future<void> _handleSubmitFeedback() async {
    if (_selectedReason == null) {
      setState(() {
        _errorMessage = 'Please select a reason before submitting.';
      });
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      final phoneNo = prefs.getString('phoneNo') ?? '';
      if (phoneNo.isEmpty) {
        throw ApiException(
          'Your phone number is unavailable. Please sign in again.',
        );
      }
      final message = _otherMsgController.text.trim();
      await _reviewRepository.submitReason(
        SubmitReviewPayload(
          phone: phoneNo,
          reason: _selectedReason!.label,
          msg: message.isEmpty ? 'msg' : message,
        ),
      );

      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _isSubmittedSuccess = true;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  void _handleCloseModal() {
    Navigator.of(context).pop();
    widget.onClose?.call();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.88;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        constraints: BoxConstraints(maxHeight: maxHeight),
        decoration: ReviewStyles.sheetContainerDecoration(context),
        child: SafeArea(
          top: false,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            child: _isSubmittedSuccess
                ? Padding(
                    key: const ValueKey('success_view'),
                    padding: EdgeInsets.fromLTRB(
                      AppDimensions.width(context, 20),
                      AppDimensions.height(context, 12),
                      AppDimensions.width(context, 20),
                      AppDimensions.height(context, 16),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Center(
                          child: Container(
                            width: AppDimensions.width(context, 42),
                            height: AppDimensions.height(context, 4.5),
                            decoration: ReviewStyles.dragHandleDecoration(),
                          ),
                        ),
                        ReviewSuccessStateView(onDone: _handleCloseModal),
                      ],
                    ),
                  )
                : Column(
                    key: const ValueKey('form_view'),
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Header
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          AppDimensions.width(context, 20),
                          AppDimensions.height(context, 12),
                          AppDimensions.width(context, 20),
                          AppDimensions.height(context, 12),
                        ),
                        child: ReviewModalHeader(onClose: _handleCloseModal),
                      ),

                      // Scrollable Options + Optional Textarea
                      Flexible(
                        child: _isLoadingReasons
                            ? Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: AppDimensions.height(context, 36),
                                ),
                                child: const CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    ReviewStyles.primaryBlue,
                                  ),
                                ),
                              )
                            : SingleChildScrollView(
                                physics: const BouncingScrollPhysics(),
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppDimensions.width(context, 20),
                                  vertical: AppDimensions.height(context, 4),
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    ..._reasons.map((item) {
                                      final isSelected =
                                          _selectedReason?.id == item.id;

                                      return Padding(
                                        padding: EdgeInsets.only(
                                          bottom: AppDimensions.height(
                                            context,
                                            10,
                                          ),
                                        ),
                                        child: ReviewOptionCard(
                                          item: item,
                                          isSelected: isSelected,
                                          onTap: () {
                                            setState(() {
                                              _selectedReason = item;
                                              _errorMessage = null;
                                            });
                                          },
                                        ),
                                      );
                                    }),

                                    AnimatedSize(
                                      duration: const Duration(
                                        milliseconds: 240,
                                      ),
                                      curve: Curves.easeOutCubic,
                                      child: (_selectedReason?.isOther ?? false)
                                          ? Padding(
                                              padding: EdgeInsets.only(
                                                top: AppDimensions.height(
                                                  context,
                                                  4,
                                                ),
                                                bottom: AppDimensions.height(
                                                  context,
                                                  8,
                                                ),
                                              ),
                                              child: ReviewAdditionalInput(
                                                controller: _otherMsgController,
                                                onChanged: (_) =>
                                                    setState(() {}),
                                              ),
                                            )
                                          : const SizedBox.shrink(),
                                    ),

                                    if (_errorMessage != null) ...[
                                      SizedBox(
                                        height: AppDimensions.height(
                                          context,
                                          4,
                                        ),
                                      ),
                                      Container(
                                        padding: EdgeInsets.all(
                                          AppDimensions.width(context, 12),
                                        ),
                                        decoration:
                                            ReviewStyles.errorBannerDecoration(
                                              context,
                                            ),
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.error_outline,
                                              color: Colors.red,
                                              size: 18,
                                            ),
                                            SizedBox(
                                              width: AppDimensions.width(
                                                context,
                                                8,
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                _errorMessage!,
                                                style: ReviewStyles.errorText(
                                                  context,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                    if (_reasons.isEmpty &&
                                        _errorMessage != null)
                                      Align(
                                        alignment: Alignment.center,
                                        child: TextButton(
                                          onPressed: _isLoadingReasons
                                              ? null
                                              : _fetchReasonsFromApi,
                                          child: const Text('Retry'),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                      ),

                      // Footer Actions
                      Container(
                        padding: EdgeInsets.fromLTRB(
                          AppDimensions.width(context, 20),
                          AppDimensions.height(context, 12),
                          AppDimensions.width(context, 20),
                          AppDimensions.height(context, 16),
                        ),
                        decoration: const BoxDecoration(
                          color: ReviewStyles.cardBackground,
                          border: Border(
                            top: BorderSide(color: ReviewStyles.border),
                          ),
                        ),
                        child: ReviewFooterButtons(
                          isSubmitEnabled: _selectedReason != null,
                          isSubmitting: _isSubmitting,
                          onStayWithUs: _handleCloseModal,
                          onSubmit: _handleSubmitFeedback,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// REUSABLE WIDGETS
// ============================================================================
class ReviewModalHeader extends StatelessWidget {
  const ReviewModalHeader({super.key, required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Container(
            width: AppDimensions.width(context, 42),
            height: AppDimensions.height(context, 4.5),
            decoration: ReviewStyles.dragHandleDecoration(),
          ),
        ),
        SizedBox(height: AppDimensions.height(context, 8)),
        Align(
          alignment: Alignment.centerRight,
          child: InkWell(
            onTap: onClose,
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: EdgeInsets.all(AppDimensions.width(context, 4)),
              child: Icon(
                Icons.close_rounded,
                size: AppDimensions.width(context, 21),
                color: ReviewStyles.secondaryText,
              ),
            ),
          ),
        ),
        Container(
          width: AppDimensions.width(context, 62),
          height: AppDimensions.width(context, 62),
          decoration: ReviewStyles.headerIconCircleDecoration(),
          child: Icon(
            Icons.rate_review_outlined,
            size: AppDimensions.width(context, 30),
            color: ReviewStyles.primaryBlue,
          ),
        ),
        SizedBox(height: AppDimensions.height(context, 14)),
        Text(
          'Before You Go!',
          textAlign: TextAlign.center,
          style: ReviewStyles.modalHeading(context),
        ),
        SizedBox(height: AppDimensions.height(context, 5)),
        Text(
          "We'd love to know what we could do better.",
          textAlign: TextAlign.center,
          style: ReviewStyles.modalSubtitle(context),
        ),
      ],
    );
  }
}

class ReviewOptionCard extends StatelessWidget {
  const ReviewOptionCard({
    super.key,
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  final ReviewReasonItem item;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.width(context, 14),
          vertical: AppDimensions.height(context, 12),
        ),
        decoration: ReviewStyles.optionCardDecoration(
          context,
          isSelected: isSelected,
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: AppDimensions.width(context, 36),
              height: AppDimensions.width(context, 36),
              decoration: ReviewStyles.optionIconBoxDecoration(
                context,
                isSelected: isSelected,
              ),
              child: Icon(
                item.icon,
                size: AppDimensions.width(context, 19),
                color: isSelected
                    ? ReviewStyles.cardBackground
                    : ReviewStyles.primaryBlue,
              ),
            ),
            SizedBox(width: AppDimensions.width(context, 12)),
            Expanded(
              child: Text(
                item.label,
                style: ReviewStyles.optionLabel(
                  context,
                  isSelected: isSelected,
                ),
              ),
            ),
            SizedBox(width: AppDimensions.width(context, 10)),
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: AppDimensions.width(context, 21),
              height: AppDimensions.width(context, 21),
              decoration: ReviewStyles.radioOuterDecoration(
                isSelected: isSelected,
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: AppDimensions.width(context, 8),
                        height: AppDimensions.width(context, 8),
                        decoration: const BoxDecoration(
                          color: ReviewStyles.cardBackground,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class ReviewAdditionalInput extends StatelessWidget {
  const ReviewAdditionalInput({
    super.key,
    required this.controller,
    required this.onChanged,
    this.maxLength = 250,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final int maxLength;

  @override
  Widget build(BuildContext context) {
    final currentCount = controller.text.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        TextField(
          controller: controller,
          maxLines: 3,
          minLines: 3,
          maxLength: maxLength,
          onChanged: onChanged,
          style: ReviewStyles.textFieldInput(context),
          buildCounter: (
            context, {
            required currentLength,
            required isFocused,
            required maxLength,
          }) => null,
          decoration: ReviewStyles.feedbackTextFieldDecoration(context),
        ),
        SizedBox(height: AppDimensions.height(context, 5)),
        Text(
          '$currentCount / $maxLength characters',
          style: ReviewStyles.charCounterText(context),
        ),
      ],
    );
  }
}

class ReviewFooterButtons extends StatelessWidget {
  const ReviewFooterButtons({
    super.key,
    required this.isSubmitEnabled,
    required this.isSubmitting,
    required this.onStayWithUs,
    required this.onSubmit,
  });

  final bool isSubmitEnabled;
  final bool isSubmitting;
  final VoidCallback onStayWithUs;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: isSubmitting ? null : onStayWithUs,
            style: ReviewStyles.stayButtonStyle(context),
            child: Text(
              'Stay With Us',
              style: ReviewStyles.stayButtonText(context),
            ),
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 12)),
        Expanded(
          flex: 2,
          child: ElevatedButton(
            onPressed: (isSubmitEnabled && !isSubmitting) ? onSubmit : null,
            style: ReviewStyles.submitButtonStyle(
              context,
              isEnabled: isSubmitEnabled && !isSubmitting,
            ),
            child: isSubmitting
                ? SizedBox(
                    width: AppDimensions.width(context, 20),
                    height: AppDimensions.width(context, 20),
                    child: const CircularProgressIndicator(
                      strokeWidth: 2.4,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        ReviewStyles.cardBackground,
                      ),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Submit Feedback',
                        style: ReviewStyles.submitButtonText(context),
                      ),
                      SizedBox(width: AppDimensions.width(context, 6)),
                      Icon(
                        Icons.arrow_forward_rounded,
                        size: AppDimensions.width(context, 18),
                        color: ReviewStyles.cardBackground,
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

class ReviewSuccessStateView extends StatelessWidget {
  const ReviewSuccessStateView({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: AppDimensions.height(context, 20),
        horizontal: AppDimensions.width(context, 8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: AppDimensions.width(context, 78),
            height: AppDimensions.width(context, 78),
            decoration: ReviewStyles.successOuterCircleDecoration(),
            alignment: Alignment.center,
            child: Container(
              width: AppDimensions.width(context, 54),
              height: AppDimensions.width(context, 54),
              decoration: ReviewStyles.successInnerCircleDecoration(),
              child: Icon(
                Icons.check_rounded,
                size: AppDimensions.width(context, 32),
                color: ReviewStyles.cardBackground,
              ),
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 18)),
          Text(
            'Thank You for Your Feedback!',
            textAlign: TextAlign.center,
            style: ReviewStyles.successHeading(context),
          ),
          SizedBox(height: AppDimensions.height(context, 8)),
          Text(
            'Your feedback helps us improve your experience.',
            textAlign: TextAlign.center,
            style: ReviewStyles.successSubtitle(context),
          ),
          SizedBox(height: AppDimensions.height(context, 24)),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onDone,
              style: ReviewStyles.submitButtonStyle(context, isEnabled: true),
              child: Text(
                'Done',
                style: ReviewStyles.submitButtonText(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
