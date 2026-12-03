import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/widgets/selected_loan_card.dart';
import '../../review_model/loan_journey_app_bar.dart';
import '../personal_details_styles.dart';

class PersonalDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const PersonalDetailsAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return LoanJourneyAppBar(
      title: Text(
        'Personal Details',
        style: PersonalDetailsStyles.appBarTitle(context),
      ),
      centerTitle: true,
      backgroundColor: AppColors.screenBackground,
    );
  }
}

class PersonalDetailsLoanIntro extends StatelessWidget {
  const PersonalDetailsLoanIntro({
    super.key,
    required this.isLapLoan,
  });

  final bool isLapLoan;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isLapLoan ? 'Tell us about yourself' : 'Tell us about yourself',
          style: PersonalDetailsStyles.text(
            context,
            size: 20,
            weight: FontWeight.w700,
            color: AppColors.darkText,
          ),
        ),
        SizedBox(height: AppDimensions.height(context, 2)),
        Text(
          isLapLoan
              ? 'Please provide your personal details to continue your Loan Against Property application.'
              : 'Please provide your personal details to continue your Personal Loan application.',
          style: PersonalDetailsStyles.body(context),
        ),
        SizedBox(height: AppDimensions.height(context, 22)),
        SelectedLoanCard(isLapLoan: isLapLoan),
      ],
    );
  }
}

class PersonalDetailsSectionCard extends StatelessWidget {
  const PersonalDetailsSectionCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppDimensions.width(context, 10)),
      decoration: PersonalDetailsStyles.cardDecoration(context),
      child: child,
    );
  }
}

class PersonalDetailsSectionHeader extends StatelessWidget {
  const PersonalDetailsSectionHeader({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: AppDimensions.width(context, 44),
          width: AppDimensions.width(context, 44),
          decoration: PersonalDetailsStyles.iconBox(context),
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: AppDimensions.width(context, 23),
            color: AppColors.blueChinta,
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 12)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: PersonalDetailsStyles.sectionTitle(context)),
              SizedBox(height: AppDimensions.height(context, 3)),
              Text(
                subtitle,
                style: PersonalDetailsStyles.text(
                  context,
                  size: 12,
                  color: AppColors.secondaryText,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class PersonalDetailsPrivacyNotice extends StatelessWidget {
  const PersonalDetailsPrivacyNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 15)),
      decoration: BoxDecoration(
        color: AppColors.illustrationBackground,
        borderRadius: BorderRadius.circular(AppDimensions.width(context, 14)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.verified_user_outlined,
            color: AppColors.blueChinta,
            size: 21,
          ),
          SizedBox(width: AppDimensions.width(context, 10)),
          Expanded(
            child: Text(
              'Your data is encrypted end-to-end. Chintamani Finlease will never share your personal information without explicit consent.',
              style: PersonalDetailsStyles.text(
                context,
                size: 12,
                color: AppColors.darkText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PersonalDetailsSecurityFooter extends StatelessWidget {
  const PersonalDetailsSecurityFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.lock_outline_rounded,
          size: 14,
          color: AppColors.blueChinta,
        ),
        SizedBox(width: AppDimensions.width(context, 5)),
        Text(
          '256-bit Bank-grade Encryption',
          style: PersonalDetailsStyles.text(
            context,
            size: 10,
            color: AppColors.secondaryText,
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 8)),
        Text(
          '•',
          style: PersonalDetailsStyles.text(
            context,
            size: 10,
            color: AppColors.secondaryText,
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 8)),
        Flexible(
          child: Text(
            'RBI Registered NBFC Partner',
            style: PersonalDetailsStyles.text(
              context,
              size: 10,
              color: AppColors.secondaryText,
            ),
          ),
        ),
      ],
    );
  }
}
