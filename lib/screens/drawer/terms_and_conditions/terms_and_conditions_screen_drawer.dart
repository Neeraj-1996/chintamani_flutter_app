import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import 'terms_and_conditions_styles.dart';

class TermsAndConditionsScreenDrawer extends StatelessWidget {
  const TermsAndConditionsScreenDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = AppDimensions.width(context, 20);
    final sectionSpacing = AppDimensions.height(context, 15);

    return Scaffold(
      backgroundColor: TermsAndConditionsStyles.pageBackground,
      appBar: _buildAppBar(context),
      body: SafeArea(
        child: ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: AppDimensions.height(context, 16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 3. Introduction Card
                const TermsIntroCard(),
                SizedBox(height: sectionSpacing),

                // 13. Important Terms Highlight Card ("Please Note")
                const TermsInfoCard(),
                SizedBox(height: sectionSpacing),

                // Introductory Legal Paragraphs
                const TermsSectionCard(
                  icon: Icons.article_outlined,
                  sectionNumber: 'Platform Overview',
                  title: 'Website & Platform Usage',
                  showDividerBetweenParagraphs: true,
                  paragraphs: [
                    'Chintamani Finlease Ltd., has their registered office at Laxmi Nagar, Delhi -110092, and is the owner of the website, www.geteasyloans.in. As a user (“User”) of this Site, the User understands that Chintamani Finlease Ltd. is an online platform providing access between multiple Users in the form of lenders, borrowers, service providers etc. with a view to facilitate lending and borrowing activities between the Users.',
                    'Your use of this Website implies that you have read, understood and agreed to abide by following, disclaimer, terms & conditions. These Terms & Conditions together with our privacy policy as provided on the Website govern your usage of the Website. If you disagree with any part of these terms and conditions, please do not use the Website.',
                  ],
                ),
                SizedBox(height: sectionSpacing),

                // 6. Section 1: General
                const TermsSectionCard(
                  icon: Icons.account_tree_outlined,
                  sectionNumber: '1',
                  title: 'General',
                  paragraphs: [
                    'The Website is an online platform bringing together borrowers and lenders willing to abide by the Terms & Conditions herein. Chintamani Finlease Ltd. is merely a facilitator providing an online platform for borrowers in need of loans from lenders and lenders willing to disburse loans to borrowers. Chintamani Finlease Ltd. merely facilitates a transaction of borrowing and lending between two such persons. Chintamani Finlease Ltd. is not a Financial Institution under the Companies Act, 2013 or the Banking Regulation Act, 1949 or any other laws for the time being in force in India. Chintamani Finlease Ltd. is also not a deposit taking company or a chit fund or a company offering any investment schemes as per the rules and regulations for the time being in force in India.',
                  ],
                ),
                SizedBox(height: sectionSpacing),

                // 7. Section 2: Eligibility (with subtle light blue accent near heading)
                const TermsSectionCard(
                  icon: Icons.fact_check_outlined,
                  sectionNumber: '2',
                  title: 'Eligibility',
                  hasHeadingAccent: true,
                  showDividerBetweenParagraphs: true,
                  paragraphs: [
                    'The User of this Website unequivocally declares and agrees that the User is a natural/legal person who has attained the age of at least 21 years and is legally allowed to enter into a contract in India. The User is allowed to utilize the services of the Website in accordance with the terms and conditions detailed hereinafter and has agreed to become a paid member of this Website and whose membership fee is not in arrears. In case, Chintamani Finlease Ltd. chooses not to charge any fee for the services provided in the Website, by registering on the Website, the User hereby undertakes to agree and abide by the Terms and Conditions detailed hereinafter.',
                    'If the User violates any of these Terms & Conditions, or otherwise violates an agreement entered into through the medium of the Website, Chintamani Finlease Ltd. may terminate the User’s membership, delete their profile and any content or information provided by the User, and/or prohibit the User from using or accessing the Website at any time in its sole discretion, with or without notice, including if it believes that the User is under 21.',
                  ],
                ),
                SizedBox(height: sectionSpacing),

                // 8. Section 3: Acceptance of Terms and Conditions
                const TermsSectionCard(
                  icon: Icons.handshake_outlined,
                  sectionNumber: '3',
                  title: 'Acceptance of Terms and Conditions',
                  paragraphs: [
                    'As a User of this Website you have agreed to the Terms and Conditions that Chintamani Finlease Ltd. has provided hereunder or anywhere else in this Website including but not limited to disclaimers on this Website. You are advised to read and understand the said Terms and Conditions and in case you do not wish to agree to these Terms and Conditions, please refrain from using the Site. The Website is an online platform providing Users registered on the Website with access to data base of lenders and borrowers. The information is also shared with third party verification agencies and collection agencies etc. Chintamani Finlease Ltd. in no manner indulges in the activities of lending or borrowing. Chintamani Finlease Ltd. is not an organization registered with the Reserve Bank of India and does not hold any license to engage in any activities relating to lending or borrowing. Chintamani Finlease Ltd. is a service provider facilitating the access between person willing to lend and person in need of borrowing. The final decision as regards lending and borrowing is also subject to the choice of the respective Users in their respective capacities as lenders or borrowers.',
                  ],
                ),
                SizedBox(height: sectionSpacing),

                // 9. Section 4: Your Account (separate paragraphs with subtle divider)
                const TermsSectionCard(
                  icon: Icons.manage_accounts_outlined,
                  sectionNumber: '4',
                  title: 'Your Account',
                  showDividerBetweenParagraphs: true,
                  paragraphs: [
                    'By using this Website as a User you hereby represent that you are of legal age to form a binding contract as per the laws prevalent in India for the time being in force. You hereby also represent that you more than 21 years of age. The User also unequivocally agrees to provide true, accurate, current and complete information about as sought by the registration form of the Website. Upon Chintamani Finlease Ltd. gaining knowledge of having any reasonable suspicion that the information provided by you is wrong, inaccurate or incorrect, Chintamani Finlease Ltd. shall immediately terminate your account without any notice to you in this regard. You shall at all times abide by the Terms and Conditions stated herein and any breach of these conditions may also lead to Chintamani Finlease Ltd. terminating your account and appropriate civil and criminal remedies will be sought against you as provided under the laws of India',
                    'Your personal information as User of this Website shall not be shared by Chintamani Finlease Ltd. to any unrelated third parties without your consent. However, in case any such information is required to be shared with a third party as directed and authorized by law or court order or any such authority legally allowed to ask for such information, Chintamani Finlease Ltd. will be at liberty to share such information. You will be duly informed of such disclosure at the time.',
                  ],
                ),
                SizedBox(height: sectionSpacing),

                // 10. Section 5: Limitation of Liability
                const TermsSectionCard(
                  icon: Icons.warning_amber_rounded,
                  sectionNumber: '5',
                  title: 'Limitation of Liability',
                  paragraphs: [
                    'Notwithstanding anything to the contrary contained herein, neither Chintamani Finlease Ltd. nor its affiliated companies, subsidiaries, officers, directors, employees or any related party shall have any liability to you or to any third party for any indirect, incidental, special or consequential damages or any loss of revenue or profits arising under or relating to these terms and conditions. To the maximum extent permitted by law, you waive, release, discharge and hold harmless Chintamani Finlease Ltd., its affiliated and subsidiary companies, and each of their directors, officers, employees, and agents, from any and all claims, losses, damages, liabilities, expenses and causes of action arising out of your use of the Website.',
                  ],
                ),
                SizedBox(height: sectionSpacing),

                // 11. Section 6: Indemnity
                const TermsSectionCard(
                  icon: Icons.balance_outlined,
                  sectionNumber: '6',
                  title: 'Indemnity',
                  paragraphs: [
                    'You agree to indemnify, save, and hold Chintamani Finlease Ltd., its affiliates, contractors, employees, officers, directors, agents and its third party associates, licensors, and partners harmless from any and all claims, losses, damages, and liabilities, costs and expenses, including without limitation legal fees and expenses, arising out of or related to your use or misuse of the services or of the Website, any violation by you of this Agreement, or any breach of the representations, warranties, and covenants made by you herein. Chintamani Finlease Ltd. reserves the right, at your expense, to assume the exclusive defense and control of any matter for which you are required to indemnify Chintamani Finlease Ltd., including rights to settle, and you agree to cooperate with Chintamani Finlease Ltd.’ defense and settlement of these claims. Chintamani Finlease Ltd. will use reasonable efforts to notify you of any claim, action, or proceeding brought by a third party that is subject to the foregoing indemnification upon becoming aware of it. This paragraph shall survive termination of this Agreement.',
                  ],
                ),
                SizedBox(height: sectionSpacing),

                // 12. Section 7: Applicable Laws
                const TermsSectionCard(
                  icon: Icons.policy_outlined,
                  sectionNumber: '7',
                  title: 'Applicable Laws',
                  paragraphs: [
                    'Your use of this Site and any Terms and Conditions stated in this policy are subject to the laws of India. In case of any disputes arising out of the use of the Website, Courts of Delhi will have exclusive jurisdiction.',
                  ],
                ),
                SizedBox(height: AppDimensions.height(context, 20)),

                // 14. Footer Section
                _buildFooter(context),
                SizedBox(height: AppDimensions.height(context, 16)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ==================== 2. APP BAR ====================
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: TermsAndConditionsStyles.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: Icon(
          Icons.chevron_left_rounded,
          color: TermsAndConditionsStyles.primaryBlue,
          size: AppDimensions.width(context, 28),
        ),
        onPressed: () => Navigator.maybePop(context),
      ),
      titleSpacing: 0,
      title: Text(
        'Terms & Conditions',
        style: TermsAndConditionsStyles.appBarTitle(context),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: TermsAndConditionsStyles.border),
      ),
    );
  }

  // ==================== 14. FOOTER SECTION ====================
  Widget _buildFooter(BuildContext context) {
    return Column(
      children: [
        Divider(height: 1, color: TermsAndConditionsStyles.border),
        SizedBox(height: AppDimensions.height(context, 14)),
        Text(
          'Please read and understand these Terms & Conditions before using the platform.',
          textAlign: TextAlign.center,
          style: TermsAndConditionsStyles.footerText(context),
        ),
      ],
    );
  }
}

// ============================================================================
// REUSABLE WIDGET 1: TermsIntroCard
// ============================================================================
class TermsIntroCard extends StatelessWidget {
  const TermsIntroCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 18)),
      decoration: TermsAndConditionsStyles.introCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 46),
                height: AppDimensions.width(context, 46),
                decoration: TermsAndConditionsStyles.iconCircleDecoration(),
                child: Icon(
                  Icons.description_outlined,
                  color: TermsAndConditionsStyles.primaryBlue,
                  size: AppDimensions.width(context, 23),
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 12)),
              Expanded(
                child: Text(
                  'Terms of Use',
                  style: TermsAndConditionsStyles.introTitle(context),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Text(
            'Please read the following terms and conditions carefully before using the Chintamani Finlease Limited platform.',
            textAlign: TextAlign.left,
            style: TermsAndConditionsStyles.introDescription(context),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// REUSABLE WIDGET 2: TermsInfoCard ("Please Note")
// ============================================================================
class TermsInfoCard extends StatelessWidget {
  const TermsInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    const highlights = [
      'Your use of the Website implies that you have read, understood, and agreed to abide by these Terms & Conditions together with our privacy policy.',
      'Users must be natural/legal persons who have attained the age of at least 21 years and are legally allowed to enter into a contract in India.',
      'Users must provide true, accurate, current, and complete information as sought by the registration form of the Website.',
      'These Terms and Conditions are subject to the laws of India, and Courts of Delhi have exclusive jurisdiction over any disputes.',
    ];

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: TermsAndConditionsStyles.infoCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.lightbulb_outline,
                color: TermsAndConditionsStyles.primaryBlue,
                size: AppDimensions.width(context, 21),
              ),
              SizedBox(width: AppDimensions.width(context, 8)),
              Text(
                'Please Note',
                style: TermsAndConditionsStyles.infoCardTitle(context),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 10)),
          ...highlights.asMap().entries.map((entry) {
            final isLast = entry.key == highlights.length - 1;
            return Padding(
              padding: EdgeInsets.only(
                bottom: isLast ? 0 : AppDimensions.height(context, 8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      top: AppDimensions.height(context, 6),
                    ),
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: const BoxDecoration(
                        color: TermsAndConditionsStyles.primaryBlue,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  SizedBox(width: AppDimensions.width(context, 10)),
                  Expanded(
                    child: Text(
                      entry.value,
                      textAlign: TextAlign.left,
                      style: TermsAndConditionsStyles.infoBulletText(context),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

// ============================================================================
// REUSABLE WIDGET 3: TermsSectionHeader
// ============================================================================
class TermsSectionHeader extends StatelessWidget {
  const TermsSectionHeader({
    super.key,
    required this.icon,
    required this.sectionNumber,
    required this.title,
    this.hasHeadingAccent = false,
  });

  final IconData icon;
  final String sectionNumber;
  final String title;
  final bool hasHeadingAccent;

  @override
  Widget build(BuildContext context) {
    final badgeText = sectionNumber.length <= 2
        ? 'SECTION $sectionNumber'
        : sectionNumber.toUpperCase();

    return Container(
      padding: hasHeadingAccent
          ? EdgeInsets.symmetric(
              horizontal: AppDimensions.width(context, 10),
              vertical: AppDimensions.height(context, 8),
            )
          : EdgeInsets.zero,
      decoration: hasHeadingAccent
          ? BoxDecoration(
              color: TermsAndConditionsStyles.secondaryBlue.withValues(
                alpha: 0.65,
              ),
              borderRadius: BorderRadius.circular(
                AppDimensions.width(context, 12),
              ),
            )
          : null,
      child: Row(
        children: [
          Container(
            width: AppDimensions.width(context, 40),
            height: AppDimensions.width(context, 40),
            decoration: TermsAndConditionsStyles.iconCircleDecoration(),
            child: Icon(
              icon,
              color: TermsAndConditionsStyles.primaryBlue,
              size: AppDimensions.width(context, 20),
            ),
          ),
          SizedBox(width: AppDimensions.width(context, 12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.width(context, 7),
                    vertical: AppDimensions.height(context, 2),
                  ),
                  decoration:
                      TermsAndConditionsStyles.sectionNumberPillDecoration(
                        context,
                      ),
                  child: Text(
                    badgeText,
                    style: TermsAndConditionsStyles.sectionNumberLabel(context),
                  ),
                ),
                SizedBox(height: AppDimensions.height(context, 4)),
                Text(
                  sectionNumber.length <= 2 ? '$sectionNumber. $title' : title,
                  style: TermsAndConditionsStyles.sectionTitle(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// REUSABLE WIDGET 4: TermsSectionCard
// ============================================================================
class TermsSectionCard extends StatelessWidget {
  const TermsSectionCard({
    super.key,
    required this.icon,
    required this.sectionNumber,
    required this.title,
    required this.paragraphs,
    this.hasHeadingAccent = false,
    this.showDividerBetweenParagraphs = false,
  });

  final IconData icon;
  final String sectionNumber;
  final String title;
  final List<String> paragraphs;
  final bool hasHeadingAccent;
  final bool showDividerBetweenParagraphs;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: TermsAndConditionsStyles.sectionCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TermsSectionHeader(
            icon: icon,
            sectionNumber: sectionNumber,
            title: title,
            hasHeadingAccent: hasHeadingAccent,
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Divider(height: 1, color: TermsAndConditionsStyles.border),
          SizedBox(height: AppDimensions.height(context, 12)),
          ...paragraphs.asMap().entries.map((entry) {
            final isLast = entry.key == paragraphs.length - 1;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.value,
                  textAlign: TextAlign.left,
                  style: TermsAndConditionsStyles.paragraph(context),
                ),
                if (!isLast) ...[
                  SizedBox(height: AppDimensions.height(context, 12)),
                  if (showDividerBetweenParagraphs) ...[
                    Divider(height: 1, color: TermsAndConditionsStyles.border),
                    SizedBox(height: AppDimensions.height(context, 12)),
                  ],
                ],
              ],
            );
          }),
        ],
      ),
    );
  }
}
