import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import 'privacy_policy_styles_drawer.dart';

class PrivacyPolicyScreenDrawer extends StatelessWidget {
  const PrivacyPolicyScreenDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = AppDimensions.width(context, 20);
    final sectionSpacing = AppDimensions.height(context, 15);

    return Scaffold(
      backgroundColor: PrivacyPolicyStyles.pageBackground,
      appBar: _buildAppBar(context),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: AppDimensions.height(context, 16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 3. Privacy Introduction Card
              _buildPrivacyIntroCard(context),
              SizedBox(height: sectionSpacing),

              // Introductory Legal Paragraphs
              PrivacySectionCard(
                icon: Icons.verified_user_outlined,
                sectionNumber: 'Overview',
                title: 'Privacy Policy & Consent',
                paragraphs: const [
                  'This Privacy Policy provides you with details about the manner in which your data is collected, stored and used by us. You are advised to read this Privacy Policy carefully. By visiting our website/mobile applications, you expressly give us consent to use and disclose your personal information in accordance with this Privacy Policy.',
                  'This Privacy Policy document (“Privacy Policy”) is published in accordance with the provisions of Rule 4 (1) of the Information Technology (Reasonable Security Practices and Procedures and Sensitive Personal Data or Information) Rules, 2011 which requires the publishing of a privacy policy for handling of or dealing in personal information including sensitive personal data or information. By visiting the website, www.chintamanifinlease.com (“Website”) or the Chintamani Finlease Limited mobile and/or web application (the “App”) (collectively, the “Platform”) and availing the services provided by us (“Services”) you agree to be bound by the terms and conditions of this Privacy Policy. The information we collect about you will depend on the products and services we offer. If you do not allow us to collect all the information we request, we may not be able to deliver all of these services effectively.',
                ],
              ),
              SizedBox(height: sectionSpacing),

              // 6. Important Information Card
              const PrivacyInfoCard(),
              SizedBox(height: sectionSpacing),

              // Section 1: How We Will Use This Information (+ Nested Subsections 1a-1d)
              PrivacySectionCard(
                icon: Icons.storage_outlined,
                sectionNumber: '1',
                title: 'How We Will Use This Information',
                paragraphs: const [
                  'For a better experience, while using our Service, we may require you to provide us with certain personally identifiable information, including but not limited to Location, Reference List, Contacts , Email, Income details . The information that we request will be retained by us and used as described in this privacy policy.',
                  'Wherever possible, we indicate the mandatory and the optional fields. You always have the option to not provide any information by choosing not to use a particular service or feature on the Platform. We also collect user account data which includes email address and user public profile information like name, photo, ASID depending on the social media or networking platform used by You like Google or Facebook to log-into an app. This information is required as a part of registration process to access our Service and it is also used to auto-populate relevant fields in the course of the interface of the App. We further collect other identifiable information such as your transactions history on the Platform when you set up a free account with us as further detailed below. While you can browse some sections of our Platform without being a registered member as mentioned above, certain activities (such as availing of loans from the third party lenders on the Platform) require registration and for you to provide the above details. The Platform will clearly display the personal information it is collecting from you, and you have the option to not provide such personal information. However, this will limit the services provided to you on the Platform.',
                  'We want to inform you that whenever you use our Service, in a case of an error in the app we collect data and information (through third party products) on your phone called Log Data. This Log Data may include information such as your device Internet Protocol (“IP”) address, device name, operating system version, the configuration of the app when utilizing our Service, the time and date of your use of the Service, and other statistics.',
                ],
                subSections: const [
                  PrivacySubSection(
                    icon: Icons.location_on_outlined,
                    code: '1(a)',
                    title: 'Device Location & Information',
                    content: 'We collect and monitor the information about the location of your device to provide serviceability of your loan application, to reduce risk associated with your loan application and to provide pre-approved customised loan offers. This also helps us to verify the address, make a better credit risk decision. We collect information about your device to provide automatic updates and additional security so that your account is not used in other people’s devices. In addition, the information provides us valuable feedback on your identity as a device holder as well as your device behaviour, thereby allowing us to improve our services and provide an enhanced customized user experience to you.',
                  ),
                  PrivacySubSection(
                    icon: Icons.contacts_outlined,
                    code: '1(b)',
                    title: 'Contact Information',
                    content: 'In the previous app versions 1.0.8 and below, as a part of the loan process through us, we were collecting and monitoring your contact information which included name, phone number and other option data to enable you to autofill the data during the loan application process. This information was also required for the purposes of risk analysis, to enable us to detect credible references, assess your risk profile and to determine your loan eligibility. In our latest app version i.e. 1.1.0 and above we will not collect and monitor contact information which includes the above information.',
                  ),
                  PrivacySubSection(
                    icon: Icons.folder_outlined,
                    code: '1(c)',
                    title: 'Storage',
                    content: 'We require storage permission so that your KYC and other relevant documents can be securely downloaded and saved on your phone. You can then easily upload the correct KYC related documents for faster loan application details filling and disbursal process. This ensures that you are provided with a seamless experience while using the application.',
                  ),
                  PrivacySubSection(
                    icon: Icons.camera_alt_outlined,
                    code: '1(d)',
                    title: 'Camera',
                    content: 'We require camera access to scan and capture the required KYC documents thereby allowing us to auto-fill relevant fields.',
                  ),
                ],
              ),
              SizedBox(height: sectionSpacing),

              // Section 2: Purpose of Information Collection
              const PrivacySectionCard(
                icon: Icons.track_changes,
                sectionNumber: '2',
                title: 'Purpose of Information Collection',
                paragraphs: [
                  'Provide our service i.e. perform credit profiling for the purpose of facilitating loans to You. Establish identity and verify the same. Monitor, improve and administer our Platform. Analyse how the Platform is used, diagnose service or technical problems and maintain security. Conduct data analysis in order to improve the Services / Products provided to the User. Send communications notifications, information regarding the products or services requested by You or process queries and applications that You have made on the Platform',
                ],
              ),
              SizedBox(height: sectionSpacing),

              // Section 3: Governing Statute
              const PrivacySectionCard(
                icon: Icons.gavel_outlined,
                sectionNumber: '3',
                title: 'Governing Statute',
                paragraphs: [
                  'This Privacy Policy is governed by and is compliant with the Information Technology( Reasonable Security Practices and Procedures and Sensitive Personal Data or Information)Rules 2011, which is designed to protect Personal Information of the End-User(s) of the Services; and other applicable rules and regulations related to privacy.',
                ],
              ),
              SizedBox(height: sectionSpacing),

              // Section 4: Cookies
              const PrivacySectionCard(
                icon: Icons.cookie_outlined,
                sectionNumber: '4',
                title: 'Cookies',
                paragraphs: [
                  'Cookies are files with a small amount of data that are commonly used as anonymous unique identifiers. These are sent to your browser from the websites that you visit and are stored on your device\'s internal memory.',
                  'This Service does not use these “cookies” explicitly. However, the app may use third party code and libraries that use “cookies” to collect information and improve their services. You have the option to either accept or refuse these cookies and know when a cookie is being sent to your device. If you choose to refuse our cookies, you may not be able to use some portions of this Service.',
                ],
              ),
              SizedBox(height: sectionSpacing),

              // 7. Section 5: Structured Information Disclosure Section
              _buildDisclosureSectionCard(context),
              SizedBox(height: sectionSpacing),

              // Section 6: Links to Other Sites
              const PrivacySectionCard(
                icon: Icons.open_in_new_outlined,
                sectionNumber: '6',
                title: 'Links to Other Sites',
                paragraphs: [
                  'This Service may contain links to other sites. If you click on a third-party link, you will be directed to that site. Note that these external sites are not operated by us. Therefore, we strongly advise you to review the Privacy Policy of these websites. We have no control over and assume no responsibility for the content, privacy policies, or practices of any third-party sites or services.',
                ],
              ),
              SizedBox(height: sectionSpacing),

              // Consent Section: Your Consent
              const PrivacySectionCard(
                icon: Icons.verified_user_outlined,
                sectionNumber: 'Consent',
                title: 'Your Consent',
                paragraphs: [
                  'By using the Platform and by providing your information, you consent to the collection, sharing, disclosure and usage of the information that you disclose on the Platform in accordance with this Privacy Policy.',
                  'If we decide to change our Privacy Policy, we will post those changes on this page so to make you aware of the information we collect, how we use it, and under what circumstances we share and disclose it.',
                ],
              ),
              SizedBox(height: sectionSpacing),

              // 8. Grievance Officer Contact Card
              const GrievanceOfficerCard(),
              SizedBox(height: AppDimensions.height(context, 20)),

              // 9. Footer
              _buildFooter(context),
              SizedBox(height: AppDimensions.height(context, 12)),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== 2. APP BAR ====================
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: PrivacyPolicyStyles.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back,
          color: PrivacyPolicyStyles.primaryBlue,
          size: AppDimensions.width(context, 22),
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
          Text(
            'Your privacy matters to us',
            style: PrivacyPolicyStyles.appBarSubtitle(context),
          ),
        ],
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: PrivacyPolicyStyles.border),
      ),
    );
  }

  // ==================== 3. PRIVACY INTRODUCTION CARD ====================
  Widget _buildPrivacyIntroCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 18)),
      decoration: PrivacyPolicyStyles.introCardDecoration(context),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: AppDimensions.width(context, 48),
            height: AppDimensions.width(context, 48),
            decoration: PrivacyPolicyStyles.iconCircleDecoration(),
            child: Icon(
              Icons.shield_outlined,
              color: PrivacyPolicyStyles.primaryBlue,
              size: AppDimensions.width(context, 24),
            ),
          ),
          SizedBox(width: AppDimensions.width(context, 14)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your Privacy Matters',
                  style: PrivacyPolicyStyles.introTitle(context),
                ),
                SizedBox(height: AppDimensions.height(context, 6)),
                Text(
                  'Learn how Chintamani Finlease Limited collects, stores, uses, and protects your personal information while providing its services.',
                  textAlign: TextAlign.left,
                  style: PrivacyPolicyStyles.introDescription(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== 7. DISCLOSURE SECTION CARD ====================
  Widget _buildDisclosureSectionCard(BuildContext context) {
    final disclosureCategories = [
      {
        'label': 'Administrators',
        'body': 'We shall provide access to your Personal information to our authorized administrative(s) for internal business purposes, who shall be under confidentiality obligations towards the same.',
      },
      {
        'label': 'Affiliates',
        'body': 'We may provide Personal Information we collect to our affiliates. For example, we may disclose Personal Information to our affiliates in order to respond to your requests for information or the Services, or to help limit your receipt of marketing materials you have requested not to receive.',
      },
      {
        'label': 'Business Partners',
        'body': 'We may use certain trusted third party companies and individuals to help us provide, analyse, and improve the Services including but not limited to data storage, maintenance services, database management, credit bureaus, rating agencies, web analytics, payment processing, and improvement of the Platform’s features. These third parties may have access to your information only for purposes of performing these tasks on our behalf and under obligations similar to those in this Privacy Policy. We may disclose your Personal Information to partners who perform business functions or hosting services on our behalf and who may be located outside India.',
      },
      {
        'label': 'Service Providers',
        'body': 'We may share your Personal Information with the service providers, including LENDER, who are working with us in connection with the operation of the Services or the Platform, so long as such service providers are subject to confidentiality restrictions consistent with this Privacy Policy.',
      },
      {
        'label': 'Legal and Regulatory Authorities',
        'body': 'We may be required to disclose your Personal Information due to legal or regulatory requirements. In such instances, we reserve the right to disclose your Personal Information as required in order to comply with our legal obligations, including but not limited to complying with court orders, warrants, or discovery requests. We may also disclose your Personal Information(a) to law enforcement officers or others; (b) to Credit Information Companies; (c) to comply with a judicial proceeding, court order, or legal process served on us or the Platform; (d) to enforce or apply this Privacy Policy or the Terms of Service or our other policies or Agreements; (e) for an insolvency proceeding involving all or part of the business or asset to which the information pertains; (f) respond to claims that any Personal Information violates the rights of third-parties; (g) or protect the rights, property, or personal safety of the Company, or the general public. You agree and acknowledge that we may not inform you prior to or after disclosures made according to this section. We want to inform users of this Service that these third parties have access to your Personal Information. The reason is to perform the tasks assigned to them on our behalf. However, they are obligated not to disclose or use the information for any other purpose.',
      },
    ];

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: PrivacyPolicyStyles.sectionCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 36),
                height: AppDimensions.width(context, 36),
                decoration: PrivacyPolicyStyles.iconRoundedBoxDecoration(
                  context,
                ),
                child: Icon(
                  Icons.share_outlined,
                  color: PrivacyPolicyStyles.primaryBlue,
                  size: AppDimensions.width(context, 19),
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SECTION 5',
                      style: PrivacyPolicyStyles.sectionBadgeText(context),
                    ),
                    Text(
                      'Information Disclosure',
                      style: PrivacyPolicyStyles.sectionHeading(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Divider(height: 1, color: PrivacyPolicyStyles.border),
          SizedBox(height: AppDimensions.height(context, 12)),
          Text(
            'We do not sell, rent, lease your Personal Information to anybody and will never do so. Keeping this in mind, we may disclose your Personal Information in the following cases:',
            textAlign: TextAlign.left,
            style: PrivacyPolicyStyles.paragraph(context),
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          ...disclosureCategories.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final isLast = index == disclosureCategories.length - 1;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['label']!,
                  style: PrivacyPolicyStyles.disclosureLabel(context),
                ),
                SizedBox(height: AppDimensions.height(context, 4)),
                Text(
                  item['body']!,
                  textAlign: TextAlign.left,
                  style: PrivacyPolicyStyles.paragraph(context),
                ),
                if (!isLast) ...[
                  SizedBox(height: AppDimensions.height(context, 12)),
                  Divider(height: 1, color: PrivacyPolicyStyles.border),
                  SizedBox(height: AppDimensions.height(context, 12)),
                ],
              ],
            );
          }),
        ],
      ),
    );
  }

  // ==================== 9. FOOTER ====================
  Widget _buildFooter(BuildContext context) {
    return Column(
      children: [
        Divider(height: 1, color: PrivacyPolicyStyles.border),
        SizedBox(height: AppDimensions.height(context, 14)),
        Text(
          'This Privacy Policy is effective as of 2020-10-05',
          textAlign: TextAlign.center,
          style: PrivacyPolicyStyles.footerText(context),
        ),
      ],
    );
  }
}

// ============================================================================
// REUSABLE WIDGET 1: PrivacySectionCard
// ============================================================================
class PrivacySectionCard extends StatelessWidget {
  const PrivacySectionCard({
    super.key,
    required this.icon,
    required this.sectionNumber,
    required this.title,
    required this.paragraphs,
    this.subSections = const [],
  });

  final IconData icon;
  final String sectionNumber;
  final String title;
  final List<String> paragraphs;
  final List<PrivacySubSection> subSections;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: PrivacyPolicyStyles.sectionCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 36),
                height: AppDimensions.width(context, 36),
                decoration: PrivacyPolicyStyles.iconRoundedBoxDecoration(
                  context,
                ),
                child: Icon(
                  icon,
                  color: PrivacyPolicyStyles.primaryBlue,
                  size: AppDimensions.width(context, 19),
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sectionNumber.length <= 2
                          ? 'SECTION $sectionNumber'
                          : sectionNumber.toUpperCase(),
                      style: PrivacyPolicyStyles.sectionBadgeText(context),
                    ),
                    Text(
                      title,
                      style: PrivacyPolicyStyles.sectionHeading(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Divider(height: 1, color: PrivacyPolicyStyles.border),
          SizedBox(height: AppDimensions.height(context, 12)),
          ...paragraphs.asMap().entries.map((entry) {
            final isLastParagraph =
                entry.key == paragraphs.length - 1 && subSections.isEmpty;
            return Padding(
              padding: EdgeInsets.only(
                bottom: isLastParagraph ? 0 : AppDimensions.height(context, 12),
              ),
              child: Text(
                entry.value,
                textAlign: TextAlign.left,
                style: PrivacyPolicyStyles.paragraph(context),
              ),
            );
          }),
          if (subSections.isNotEmpty) ...[
            SizedBox(height: AppDimensions.height(context, 4)),
            ...subSections.asMap().entries.map((entry) {
              final isLastSub = entry.key == subSections.length - 1;
              return Padding(
                padding: EdgeInsets.only(
                  bottom: isLastSub ? 0 : AppDimensions.height(context, 10),
                ),
                child: entry.value,
              );
            }),
          ],
        ],
      ),
    );
  }
}

// ============================================================================
// REUSABLE WIDGET 2: PrivacySubSection
// ============================================================================
class PrivacySubSection extends StatelessWidget {
  const PrivacySubSection({
    super.key,
    required this.icon,
    required this.code,
    required this.title,
    required this.content,
  });

  final IconData icon;
  final String code;
  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 14)),
      decoration: PrivacyPolicyStyles.subSectionDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: PrivacyPolicyStyles.primaryBlue,
                size: AppDimensions.width(context, 18),
              ),
              SizedBox(width: AppDimensions.width(context, 8)),
              Expanded(
                child: Text(
                  '$code $title',
                  style: PrivacyPolicyStyles.subSectionHeading(context),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 8)),
          Text(
            content,
            textAlign: TextAlign.left,
            style: PrivacyPolicyStyles.paragraph(context),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// REUSABLE WIDGET 3: PrivacyInfoCard
// ============================================================================
class PrivacyInfoCard extends StatelessWidget {
  const PrivacyInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    const highlights = [
      'Personally identifiable information such as Location, Reference List, Contacts, Email, and Income details may be required to avail loan services on the Platform.',
      'Device location and device information are monitored to check loan serviceability, verify address, reduce risk, and provide customized loan offers.',
      'In app version 1.1.0 and above, contact information is no longer collected or monitored (unlike versions 1.0.8 and below).',
      'Storage permission is used solely so KYC and relevant loan documents can be downloaded, saved, and uploaded smoothly.',
      'Camera access is used to scan and capture required KYC documents to auto-fill relevant application fields.',
    ];

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: PrivacyPolicyStyles.infoCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                color: PrivacyPolicyStyles.primaryBlue,
                size: AppDimensions.width(context, 21),
              ),
              SizedBox(width: AppDimensions.width(context, 8)),
              Text(
                'Important Information',
                style: PrivacyPolicyStyles.infoCardTitle(context),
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
                        color: PrivacyPolicyStyles.primaryBlue,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  SizedBox(width: AppDimensions.width(context, 10)),
                  Expanded(
                    child: Text(
                      entry.value,
                      textAlign: TextAlign.left,
                      style: PrivacyPolicyStyles.infoBulletText(context),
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
// REUSABLE WIDGET 4: GrievanceOfficerCard
// ============================================================================
class GrievanceOfficerCard extends StatelessWidget {
  const GrievanceOfficerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: PrivacyPolicyStyles.sectionCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Light Blue Card Header
          Container(
            padding: EdgeInsets.all(AppDimensions.width(context, 16)),
            decoration: PrivacyPolicyStyles.grievanceHeaderDecoration(context),
            child: Row(
              children: [
                Container(
                  width: AppDimensions.width(context, 38),
                  height: AppDimensions.width(context, 38),
                  decoration: const BoxDecoration(
                    color: PrivacyPolicyStyles.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.support_agent_outlined,
                    color: PrivacyPolicyStyles.primaryBlue,
                    size: AppDimensions.width(context, 20),
                  ),
                ),
                SizedBox(width: AppDimensions.width(context, 12)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CONTACT & SUPPORT',
                        style: PrivacyPolicyStyles.sectionBadgeText(context),
                      ),
                      Text(
                        'Grievance Officer',
                        style: PrivacyPolicyStyles.sectionHeading(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Contact Rows with Subtle Dividers
          Padding(
            padding: EdgeInsets.all(AppDimensions.width(context, 16)),
            child: Column(
              children: [
                const ContactInfoRow(
                  icon: Icons.person_outline,
                  label: 'Name',
                  value: 'D P Bhutani',
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: AppDimensions.height(context, 10),
                  ),
                  child: Divider(height: 1, color: PrivacyPolicyStyles.border),
                ),
                const ContactInfoRow(
                  icon: Icons.location_on_outlined,
                  label: 'Address',
                  value: '216 Ansal Vikas Deep Building, Laxmi Nagar District Centre, Near Nirman Vihar Metro Station, Delhi - 110092',
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: AppDimensions.height(context, 10),
                  ),
                  child: Divider(height: 1, color: PrivacyPolicyStyles.border),
                ),
                const ContactInfoRow(
                  icon: Icons.phone_outlined,
                  label: 'Phone',
                  value: '+91 - 9212038639',
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: AppDimensions.height(context, 10),
                  ),
                  child: Divider(height: 1, color: PrivacyPolicyStyles.border),
                ),
                const ContactInfoRow(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  value: 'care@chintamanifinlease.com',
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
// REUSABLE WIDGET 5: ContactInfoRow
// ============================================================================
class ContactInfoRow extends StatelessWidget {
  const ContactInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: AppDimensions.width(context, 34),
          height: AppDimensions.width(context, 34),
          decoration: PrivacyPolicyStyles.iconRoundedBoxDecoration(context),
          child: Icon(
            icon,
            color: PrivacyPolicyStyles.primaryBlue,
            size: AppDimensions.width(context, 18),
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 12)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: PrivacyPolicyStyles.contactLabel(context)),
              SizedBox(height: AppDimensions.height(context, 2)),
              Text(
                value,
                textAlign: TextAlign.left,
                style: PrivacyPolicyStyles.contactValue(context),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
