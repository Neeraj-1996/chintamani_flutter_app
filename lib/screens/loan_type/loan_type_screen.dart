import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/routes/app_routes.dart';
import 'loan_type_card.dart';
import 'loan_type_styles.dart';

class LoanTypeScreen extends StatelessWidget {
  const LoanTypeScreen({
    super.key,
    this.onBack,
    this.onPersonalLoan,
    this.onPropertyLoan,
  });

  final VoidCallback? onBack;
  final VoidCallback? onPersonalLoan;
  final VoidCallback? onPropertyLoan;

  Widget _buildHelpSection(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 10),
        vertical: AppDimensions.height(context, 10),
      ),
      decoration: LoanTypeStyles.helpDecoration(context),
      child: Row(
        children: [
          Container(
            height: AppDimensions.height(context, 10),
            width: AppDimensions.width(context, 10),
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.help_outline_rounded,
              color: AppColors.blueChinta,
              size: AppDimensions.fontSize(context, 16),
            ),
          ),
          SizedBox(width: AppDimensions.width(context, 20)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Need Help Choosing?',
                  style: LoanTypeStyles.helpTitle(context),
                ),
                SizedBox(height: AppDimensions.height(context, 5)),
                Text(
                  'Select your preferred loan type to explore your eligibility and proceed.',
                  style: LoanTypeStyles.helpDescription(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: LoanTypeStyles.horizontalPadding(context),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: AppDimensions.height(context, 12)),

                GestureDetector(
                  onTap: onBack ?? () => Navigator.pop(context),
                  child: SizedBox(
                    height: AppDimensions.height(context, 48),
                    width: AppDimensions.width(context, 48),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Icon(
                        Icons.arrow_back_rounded,
                        color: AppColors.primaryText,
                        size: AppDimensions.fontSize(context, 32),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: AppDimensions.height(context, 10)),

                Text(
                  'Choose Your Loan Type',
                  style: LoanTypeStyles.heading(context),
                ),

                SizedBox(height: AppDimensions.height(context, 12)),

                Text(
                  'Select the loan option that best suits your financial needs and get started with a simple and hassle-free application process.',
                  style: LoanTypeStyles.description(context),
                ),

                SizedBox(height: AppDimensions.height(context, 36)),

                LoanTypeCard(
                  title: 'Personal Loan',
                  badge: 'Instant',
                  isAccordion: true,
                  description: 'Get financial assistance for your personal needs, including medical expenses, education, travel, or unexpected expenses.',
                  image: AppAssets.loanType1,
                  benefits: const [
                    'No collateral required',
                    'Simple documentation',
                    'Easy application process',
                  ],
                  buttonLabel: 'Apply for Personal Loan',
                  onPressed:
                      onPersonalLoan ??
                      () =>
                          Navigator.of(context)
                              .pushNamed(AppRoutes.personalLoan),
                ),

                SizedBox(height: AppDimensions.height(context, 20)),

                LoanTypeCard(
                  title: 'Loan Against Property',
                  badge: 'High Value',
                  isAccordion: true,
                  description: 'Unlock the financial value of your property and get access to funds for your personal or business requirements.',
                  image: AppAssets.loanType2,
                  benefits: const [
                    'Property-backed financing',
                    'Higher loan amount options',
                    'Flexible repayment options',
                  ],
                  buttonLabel: 'Apply for Loan Against Property',
                  onPressed:
                      onPropertyLoan ??
                      () =>
                          Navigator.of(context)
                              .pushNamed(AppRoutes.loanAgainstProperty),
                ),

                SizedBox(height: AppDimensions.height(context, 30)),

                _buildHelpSection(context),

                SizedBox(height: AppDimensions.height(context, 24)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
