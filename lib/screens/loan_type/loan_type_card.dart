import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/widgets/app_button.dart';
import 'loan_type_styles.dart';

class LoanTypeCard extends StatelessWidget {
  const LoanTypeCard({
    super.key,
    required this.title,
    required this.badge,
    required this.description,
    required this.image,
    required this.benefits,
    required this.buttonLabel,
    required this.onPressed,
    this.isAccordion = false,
  });

  final String title;
  final String badge;
  final String description;
  final String image;
  final List<String> benefits;
  final String buttonLabel;
  final VoidCallback onPressed;
  final bool isAccordion;

  Widget _buildHeader(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Text(title, style: LoanTypeStyles.cardTitle(context))),
        SizedBox(width: AppDimensions.width(context, 10)),
        Container(
          margin: EdgeInsets.only(top: AppDimensions.height(context, 4)),
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.width(context, 15),
            vertical: AppDimensions.height(context, 7),
          ),
          decoration: LoanTypeStyles.badgeDecoration(context),
          child: Text(badge, style: LoanTypeStyles.badgeText(context)),
        ),
      ],
    );
  }

  Widget _buildIllustration(BuildContext context) {
    return Container(
      width: double.infinity,
      height: AppDimensions.height(context, 210),
      padding: EdgeInsets.all(AppDimensions.width(context, 0)),
      decoration: LoanTypeStyles.illustrationDecoration(context),
      child: Image.asset(
        image,
        width: AppDimensions.width(context, 250),
        height: AppDimensions.height(context, 250),
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Icon(
            Icons.image_outlined,
            size: AppDimensions.fontSize(context, 20),
            color: AppColors.blueChinta,
          );
        },
      ),
    );
  }

  Widget _buildBenefit(BuildContext context, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppDimensions.height(context, 10)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle_outline_rounded,
            color: AppColors.blueChinta,
            size: AppDimensions.fontSize(context, 23),
          ),
          SizedBox(width: AppDimensions.width(context, 14)),
          Expanded(
            child: Text(text, style: LoanTypeStyles.benefitText(context)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 10)),
      decoration: LoanTypeStyles.cardDecoration(context),
      child: isAccordion
          ? Material(
              color: Colors.transparent,
              child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                childrenPadding: EdgeInsets.zero,
                title: _buildHeader(context),
                children: [_buildDetails(context, includeHeader: false)],
              ),
            )
          : _buildDetails(context, includeHeader: true),
    );
  }

  Widget _buildDetails(BuildContext context, {required bool includeHeader}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildIllustration(context),
        SizedBox(
          height: AppDimensions.height(context, includeHeader ? 27 : 16),
        ),
        if (includeHeader) _buildHeader(context),
        if (includeHeader) SizedBox(height: AppDimensions.height(context, 12)),
        Text(description, style: LoanTypeStyles.cardDescription(context)),
        SizedBox(height: AppDimensions.height(context, 23)),
        Container(
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(
            AppDimensions.width(context, 18),
            AppDimensions.height(context, 20),
            AppDimensions.width(context, 16),
            AppDimensions.height(context, 3),
          ),
          decoration: LoanTypeStyles.benefitsDecoration(context),
          child: Column(
            children: benefits
                .map((benefit) => _buildBenefit(context, benefit))
                .toList(),
          ),
        ),
        SizedBox(height: AppDimensions.height(context, 23)),
        AppButton(
          label: buttonLabel,
          onPressed: onPressed,
          showArrow: true,
          minimumHeight: 50,
          backgroundColor: AppColors.blueChinta,
          foregroundColor: AppColors.white,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ],
    );
  }
}
