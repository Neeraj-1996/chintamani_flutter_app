import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import 'privacy_policy_styles.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.width(context, 16),
          vertical: AppDimensions.height(context, 14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeaderBanner(context),
            SizedBox(height: AppDimensions.height(context, 14)),

            // Intro Card
            _buildIntroCard(context),
            SizedBox(height: AppDimensions.height(context, 12)),

            // Section 1 + Subsections (a, b, c, d)
            _buildSection1Card(context),
            SizedBox(height: AppDimensions.height(context, 12)),

            // Section 2
            _buildClauseCard(
              context,
              number: '02',
              title: 'Purpose of Collection of Information',
              paragraphs: const [
                'Provide our service i.e. perform credit profiling for the purpose of facilitating loans to You. Establish identity and verify the same. Monitor, improve and administer our Platform. Analyse how the Platform is used, diagnose service or technical problems and maintain security. Conduct data analysis in order to improve the Services / Products provided to the User. Send communications notifications, information regarding the products or services requested by You or process queries and applications that You have made on the Platform.',
              ],
            ),
            SizedBox(height: AppDimensions.height(context, 12)),

            // Section 3
            _buildClauseCard(
              context,
              number: '03',
              title: 'Governing Statute',
              paragraphs: const [
                'This Privacy Policy is governed by and is compliant with the Information Technology (Reasonable Security Practices and Procedures and Sensitive Personal Data or Information) Rules 2011, which is designed to protect Personal Information of the End-User(s) of the Services; and other applicable rules and regulations related to privacy.',
              ],
            ),
            SizedBox(height: AppDimensions.height(context, 12)),

            // Section 4
            _buildClauseCard(
              context,
              number: '04',
              title: 'Cookies',
              paragraphs: const [
                'Cookies are files with a small amount of data that are commonly used as anonymous unique identifiers. These are sent to your browser from the websites that you visit and are stored on your device\'s internal memory.',
                'This Service does not use these “cookies” explicitly. However, the app may use third party code and libraries that use “cookies” to collect information and improve their services. You have the option to either accept or refuse these cookies and know when a cookie is being sent to your device. If you choose to refuse our cookies, you may not be able to use some portions of this Service.',
              ],
            ),
            SizedBox(height: AppDimensions.height(context, 12)),

            // Section 5
            _buildClauseCard(
              context,
              number: '05',
              title: 'Disclosures',
              paragraphs: const [
                'We do not sell, rent, lease your Personal Information to anybody and will never do so. Keeping this in mind, we may disclose your Personal Information in the following cases:\n\n'
                    '• Administrators: We shall provide access to your Personal information to our authorized administrative(s) for internal business purposes, who shall be under confidentiality obligations towards the same.\n\n'
                    '• Affiliates: We may provide Personal Information we collect to our affiliates. For example, we may disclose Personal Information to our affiliates in order to respond to your requests for information or the Services, or to help limit your receipt of marketing materials you have requested not to receive.\n\n'
                    '• Business Partners: We may use certain trusted third party companies and individuals to help us provide, analyse, and improve the Services including but not limited to data storage, maintenance services, database management, credit bureaus, rating agencies, web analytics, payment processing, and improvement of the Platform’s features. These third parties may have access to your information only for purposes of performing these tasks on our behalf and under obligations similar to those in this Privacy Policy. We may disclose your Personal Information to partners who perform business functions or hosting services on our behalf and who may be located outside India.\n\n'
                    '• Service Providers: We may share your Personal Information with the service providers, including LENDER, who are working with us in connection with the operation of the Services or the Platform, so long as such service providers are subject to confidentiality restrictions consistent with this Privacy Policy.\n\n'
                    '• Legal and Regulatory Authorities: We may be required to disclose your Personal Information due to legal or regulatory requirements. In such instances, we reserve the right to disclose your Personal Information as required in order to comply with our legal obligations, including but not limited to complying with court orders, warrants, or discovery requests. We may also disclose your Personal Information (a) to law enforcement officers or others; (b) to Credit Information Companies; (c) to comply with a judicial proceeding, court order, or legal process served on us or the Platform; (d) to enforce or apply this Privacy Policy or the Terms of Service or our other policies or Agreements; (e) for an insolvency proceeding involving all or part of the business or asset to which the information pertains; (f) respond to claims that any Personal Information violates the rights of third-parties; (g) or protect the rights, property, or personal safety of the Company, or the general public. You agree and acknowledge that we may not inform you prior to or after disclosures made according to this section. We want to inform users of this Service that these third parties have access to your Personal Information. The reason is to perform the tasks assigned to them on our behalf. However, they are obligated not to disclose or use the information for any other purpose.',
              ],
            ),
            SizedBox(height: AppDimensions.height(context, 12)),

            // Section 6
            _buildClauseCard(
              context,
              number: '06',
              title: 'Links to Other Sites',
              paragraphs: const [
                'This Service may contain links to other sites. If you click on a third-party link, you will be directed to that site. Note that these external sites are not operated by us. Therefore, we strongly advise you to review the Privacy Policy of these websites. We have no control over and assume no responsibility for the content, privacy policies, or practices of any third-party sites or services.',
              ],
            ),
            SizedBox(height: AppDimensions.height(context, 12)),

            // Section 7 (Your Consent)
            _buildClauseCard(
              context,
              number: '07',
              title: 'Your Consent',
              paragraphs: const [
                'By using the Platform and by providing your information, you consent to the collection, sharing, disclosure and usage of the information that you disclose on the Platform in accordance with this Privacy Policy.',
                'If we decide to change our Privacy Policy, we will post those changes on this page so to make you aware of the information we collect, how we use it, and under what circumstances we share and disclose it.',
              ],
            ),
            SizedBox(height: AppDimensions.height(context, 14)),

            // Grievance Officer Card
            _buildGrievanceOfficerCard(context),
            SizedBox(height: AppDimensions.height(context, 20)),
          ],
        ),
      ),
    );
  }

  // ==================== APP BAR ====================
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new,
          color: AppColors.primaryText,
          size: AppDimensions.width(context, 18),
        ),
        onPressed: () => Navigator.maybePop(context),
      ),
      titleSpacing: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Privacy Policy',
            style: PrivacyPolicyStyles.appBarTitle(context),
          ),
          SizedBox(height: AppDimensions.height(context, 2)),
          Row(
            children: [
              Icon(
                Icons.verified_user_outlined,
                size: AppDimensions.width(context, 12),
                color: AppColors.blueChinta,
              ),
              SizedBox(width: AppDimensions.width(context, 4)),
              Text(
                'IT Rules 2011 Compliant',
                style: PrivacyPolicyStyles.appBarSubtitle(context),
              ),
            ],
          ),
        ],
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: AppColors.borderColor),
      ),
    );
  }

  // ==================== HEADER BANNER ====================
  Widget _buildHeaderBanner(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: PrivacyPolicyStyles.heroBannerDecoration(context),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimensions.width(context, 10),
                    vertical: AppDimensions.height(context, 4),
                  ),
                  decoration: PrivacyPolicyStyles.pillBadgeDecoration(context),
                  child: Text(
                    'DATA PROTECTION & PRIVACY',
                    style: PrivacyPolicyStyles.badgeText(context),
                  ),
                ),
                SizedBox(height: AppDimensions.height(context, 8)),
                Text(
                  'How We Collect &\nProtect Your Data',
                  style: PrivacyPolicyStyles.heroTitle(context),
                ),
                SizedBox(height: AppDimensions.height(context, 6)),
                Text(
                  'Effective as of 2020-10-05 • Chintamani Finlease Limited',
                  style: PrivacyPolicyStyles.effectiveDateText(context),
                ),
              ],
            ),
          ),
          SizedBox(width: AppDimensions.width(context, 12)),
          Container(
            width: AppDimensions.width(context, 52),
            height: AppDimensions.width(context, 52),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(
                AppDimensions.width(context, 14),
              ),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Icon(
              Icons.privacy_tip_outlined,
              color: AppColors.blueChinta,
              size: AppDimensions.width(context, 26),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== INTRO CARD ====================
  Widget _buildIntroCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: PrivacyPolicyStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'This Privacy Policy provides you with details about the manner in which your data is collected, stored and used by us. You are advised to read this Privacy Policy carefully. By visiting our website/mobile applications, you expressly give us consent to use and disclose your personal information in accordance with this Privacy Policy.',
            textAlign: TextAlign.justify,
            style: PrivacyPolicyStyles.paragraph(context),
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Text(
            'This Privacy Policy document (“Privacy Policy”) is published in accordance with the provisions of Rule 4 (1) of the Information Technology (Reasonable Security Practices and Procedures and Sensitive Personal Data or Information) Rules, 2011 which requires the publishing of a privacy policy for handling of or dealing in personal information including sensitive personal data or information. By visiting the website, www.chintamanifinlease.com (“Website”) or the Chintamani Finlease Limited mobile and/or web application (the “App”) (collectively, the “Platform”) and availing the services provided by us (“Services”) you agree to be bound by the terms and conditions of this Privacy Policy. The information we collect about you will depend on the products and services we offer. If you do not allow us to collect all the information we request, we may not be able to deliver all of these services effectively.',
            textAlign: TextAlign.justify,
            style: PrivacyPolicyStyles.paragraph(context),
          ),
        ],
      ),
    );
  }

  // ==================== SECTION 1 + SUBSECTIONS CARD ====================
  Widget _buildSection1Card(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: PrivacyPolicyStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 9),
                  vertical: AppDimensions.height(context, 5),
                ),
                decoration: PrivacyPolicyStyles.sectionNumberDecoration(
                  context,
                ),
                child: Text(
                  '01',
                  style: PrivacyPolicyStyles.sectionNumberText(context),
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: Text(
                  'How We Will Use This Information',
                  style: PrivacyPolicyStyles.subHeading(context),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Divider(height: 1, color: AppColors.borderColor),
          SizedBox(height: AppDimensions.height(context, 12)),
          Text(
            'For a better experience, while using our Service, we may require you to provide us with certain personally identifiable information, including but not limited to Location, Reference List, Contacts, Email, Income details. The information that we request will be retained by us and used as described in this privacy policy.',
            textAlign: TextAlign.justify,
            style: PrivacyPolicyStyles.paragraph(context),
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Text(
            'Wherever possible, we indicate the mandatory and the optional fields. You always have the option to not provide any information by choosing not to use a particular service or feature on the Platform. We also collect user account data which includes email address and user public profile information like name, photo, ASID depending on the social media or networking platform used by You like Google or Facebook to log-into an app. This information is required as a part of registration process to access our Service and it is also used to auto-populate relevant fields in the course of the interface of the App. We further collect other identifiable information such as your transactions history on the Platform when you set up a free account with us as further detailed below. While you can browse some sections of our Platform without being a registered member as mentioned above, certain activities (such as availing of loans from the third party lenders on the Platform) require registration and for you to provide the above details. The Platform will clearly display the personal information it is collecting from you, and you have the option to not provide such personal information. However, this will limit the services provided to you on the Platform.',
            textAlign: TextAlign.justify,
            style: PrivacyPolicyStyles.paragraph(context),
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Text(
            'We want to inform you that whenever you use our Service, in a case of an error in the app we collect data and information (through third party products) on your phone called Log Data. This Log Data may include information such as your device Internet Protocol (“IP”) address, device name, operating system version, the configuration of the app when utilizing our Service, the time and date of your use of the Service, and other statistics.',
            textAlign: TextAlign.justify,
            style: PrivacyPolicyStyles.paragraph(context),
          ),
          SizedBox(height: AppDimensions.height(context, 14)),

          // Subsection a
          _buildSubPermissionBox(
            context,
            icon: Icons.location_on_outlined,
            title: 'a. Collection of Device Location and Device Information',
            body: 'We collect and monitor the information about the location of your device to provide serviceability of your loan application, to reduce risk associated with your loan application and to provide pre-approved customised loan offers. This also helps us to verify the address, make a better credit risk decision. We collect information about your device to provide automatic updates and additional security so that your account is not used in other people’s devices. In addition, the information provides us valuable feedback on your identity as a device holder as well as your device behaviour, thereby allowing us to improve our services and provide an enhanced customized user experience to you.',
          ),
          SizedBox(height: AppDimensions.height(context, 10)),

          // Subsection b
          _buildSubPermissionBox(
            context,
            icon: Icons.contacts_outlined,
            title: 'b. Collection of Contact Information',
            body: 'In the previous app versions 1.0.8 and below, as a part of the loan process through us, we were collecting and monitoring your contact information which included name, phone number and other option data to enable you to autofill the data during the loan application process. This information was also required for the purposes of risk analysis, to enable us to detect credible references, assess your risk profile and to determine your loan eligibility. In our latest app version i.e. 1.1.0 and above we will not collect and monitor contact information which includes the above information.',
          ),
          SizedBox(height: AppDimensions.height(context, 10)),

          // Subsection c
          _buildSubPermissionBox(
            context,
            icon: Icons.folder_outlined,
            title: 'c. Storage',
            body: 'We require storage permission so that your KYC and other relevant documents can be securely downloaded and saved on your phone. You can then easily upload the correct KYC related documents for faster loan application details filling and disbursal process. This ensures that you are provided with a seamless experience while using the application.',
          ),
          SizedBox(height: AppDimensions.height(context, 10)),

          // Subsection d
          _buildSubPermissionBox(
            context,
            icon: Icons.camera_alt_outlined,
            title: 'd. Camera',
            body: 'We require camera access to scan and capture the required KYC documents thereby allowing us to auto-fill relevant fields.',
          ),
        ],
      ),
    );
  }

  Widget _buildSubPermissionBox(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String body,
  }) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 12)),
      decoration: PrivacyPolicyStyles.subSectionBoxDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: AppDimensions.width(context, 16),
                color: AppColors.blueChinta,
              ),
              SizedBox(width: AppDimensions.width(context, 6)),
              Expanded(
                child: Text(
                  title,
                  style: PrivacyPolicyStyles.minorSubHeading(context),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 6)),
          Text(
            body,
            textAlign: TextAlign.justify,
            style: PrivacyPolicyStyles.paragraph(context),
          ),
        ],
      ),
    );
  }

  // ==================== GENERIC CLAUSE CARD ====================
  Widget _buildClauseCard(
    BuildContext context, {
    required String number,
    required String title,
    required List<String> paragraphs,
  }) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: PrivacyPolicyStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 9),
                  vertical: AppDimensions.height(context, 5),
                ),
                decoration: PrivacyPolicyStyles.sectionNumberDecoration(
                  context,
                ),
                child: Text(
                  number,
                  style: PrivacyPolicyStyles.sectionNumberText(context),
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: Text(
                  title,
                  style: PrivacyPolicyStyles.subHeading(context),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Divider(height: 1, color: AppColors.borderColor),
          SizedBox(height: AppDimensions.height(context, 12)),
          ...paragraphs.asMap().entries.map((entry) {
            final isLast = entry.key == paragraphs.length - 1;
            return Padding(
              padding: EdgeInsets.only(
                bottom: isLast ? 0 : AppDimensions.height(context, 12),
              ),
              child: Text(
                entry.value,
                textAlign: TextAlign.justify,
                style: PrivacyPolicyStyles.paragraph(context),
              ),
            );
          }),
        ],
      ),
    );
  }

  // ==================== GRIEVANCE OFFICER CARD ====================
  Widget _buildGrievanceOfficerCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: PrivacyPolicyStyles.grievanceCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 36),
                height: AppDimensions.width(context, 36),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(
                    AppDimensions.width(context, 10),
                  ),
                ),
                child: Icon(
                  Icons.support_agent_outlined,
                  color: AppColors.blueChinta,
                  size: AppDimensions.width(context, 20),
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: Text(
                  'Grievance Officer',
                  style: PrivacyPolicyStyles.subHeading(context),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Divider(height: 1, color: AppColors.badgeBackground),
          SizedBox(height: AppDimensions.height(context, 12)),
          _buildGrievanceRow(context, label: 'Name', value: 'D P Bhutani'),
          SizedBox(height: AppDimensions.height(context, 8)),
          _buildGrievanceRow(
            context,
            label: 'Address',
            value: '216 Ansal Vikas Deep Building, Laxmi Nagar District Centre, Near Nirman Vihar Metro Station, Delhi - 110092',
          ),
          SizedBox(height: AppDimensions.height(context, 8)),
          _buildGrievanceRow(
            context,
            label: 'Phone',
            value: '+91 - 9212038639',
          ),
          SizedBox(height: AppDimensions.height(context, 8)),
          _buildGrievanceRow(
            context,
            label: 'Email',
            value: 'care@chintamanifinlease.com',
          ),
        ],
      ),
    );
  }

  Widget _buildGrievanceRow(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: PrivacyPolicyStyles.grievanceLabel(context)),
        SizedBox(height: AppDimensions.height(context, 2)),
        Text(value, style: PrivacyPolicyStyles.grievanceValue(context)),
      ],
    );
  }
}
