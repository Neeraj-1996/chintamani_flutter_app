import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';
import 'contact_us_styles.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _areaController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  String? _selectedSubject;
  bool _isSubmitting = false;

  TextStyle _textStyle({
    required double size,
    FontWeight weight = FontWeight.w400,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: AppFonts.family,
      fontSize: size,
      fontWeight: weight,
      color: color,
    );
  }

  double _w(double value) => AppDimensions.width(context, value);

  double _h(double value) => AppDimensions.height(context, value);

  double _sp(double value) => AppDimensions.fontSize(context, value);

  final List<String> _subjects = const [
    'Loan Inquiry',
    'EMI / Repayment Issue',
    'Document / KYC Support',
    'Field Executive Feedback',
    'Other Grievance',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _areaController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);
    // Replace with ApiClient().dio.post(ApiEndpoints.contactUs, data: ...)
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;

    setState(() => _isSubmitting = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Your message has been submitted. Our team will contact you shortly.',
        ),
        backgroundColor: ContactUsStyles.brandNavy,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ContactUsStyles.pageBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: _w(16), vertical: _h(14)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(),
              SizedBox(height: _h(20)),
              _buildHeroHeader(),
              SizedBox(height: _h(20)),
              _buildFormCard(),
              SizedBox(height: _h(18)),
              _buildFooterSecurityNote(),
              SizedBox(height: _h(12)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: _w(40),
            height: _w(40),
            decoration: ContactUsStyles.backButtonDecoration,
            child: Icon(
              Icons.arrow_back,
              size: _sp(18),
              color: AppColors.primaryText,
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: _w(12), vertical: _h(6)),
          decoration: ContactUsStyles.brandBadgeDecoration,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.verified_user,
                size: _sp(14),
                color: ContactUsStyles.brandNavy,
              ),
              SizedBox(width: _w(6)),
              Text(
                'Chintamani Finlease Ltd.',
                style: _textStyle(
                  size: 12,
                  weight: FontWeight.w700,
                  color: ContactUsStyles.brandNavy,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeroHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: _w(48),
          height: _w(48),
          decoration: ContactUsStyles.heroIconBox,
          child: Icon(
            Icons.help_rounded,
            size: _sp(24),
            color: ContactUsStyles.brandNavy,
          ),
        ),
        SizedBox(height: _h(14)),
        Text(
          'Contact Us',
          style: _textStyle(
            size: 24,
            weight: FontWeight.w800,
            color: ContactUsStyles.brandNavy,
          ),
        ),
        SizedBox(height: _h(6)),
        Text(
          'Have a question about our loans or services? Reach out to us and our team will get back to you shortly.',
          style: _textStyle(size: 13.5, color: AppColors.secondaryText),
        ),
      ],
    );
  }

  Widget _buildFormCard() {
    return Container(
      padding: EdgeInsets.all(_w(18)),
      decoration: ContactUsStyles.formCard,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel('Full Name'),
            TextFormField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              style: _textStyle(size: 14),
              decoration: ContactUsStyles.inputDecoration(
                context: context,
                hintText: 'Enter your full name',
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Full name is required'
                  : null,
            ),
            SizedBox(height: _h(16)),

            _buildLabel('Email Address'),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              style: _textStyle(size: 14),
              decoration: ContactUsStyles.inputDecoration(
                context: context,
                hintText: 'Enter your email address',
                prefixIcon: Icons.mail_outline_rounded,
              ),
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return 'Email address is required';
                }
                if (!v.contains('@')) return 'Enter a valid email address';
                return null;
              },
            ),
            SizedBox(height: _h(16)),

            _buildLabel('Phone Number'),
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
              style: _textStyle(size: 14),
              decoration: ContactUsStyles.inputDecoration(
                context: context,
                hintText: 'Enter your mobile number',
                prefixIcon: Icons.phone_outlined,
              ),
              validator: (v) {
                if (v == null || v.trim().length != 10) {
                  return 'Enter a valid 10-digit mobile number';
                }
                return null;
              },
            ),
            SizedBox(height: _h(16)),

            _buildLabel('Subject'),
            DropdownButtonFormField<String>(
              initialValue: _selectedSubject,
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.secondaryText,
                size: _sp(22),
              ),
              style: _textStyle(size: 14, color: AppColors.primaryText),
              decoration: ContactUsStyles.inputDecoration(
                context: context,
                hintText: 'Select grievance subject',
              ),
              items: _subjects
                  .map(
                    (subject) => DropdownMenuItem(
                      value: subject,
                      child: Text(subject, style: _textStyle(size: 14)),
                    ),
                  )
                  .toList(),
              onChanged: (val) => setState(() => _selectedSubject = val),
              validator: (v) => v == null ? 'Please select a subject' : null,
            ),
            SizedBox(height: _h(16)),

            _buildLabel('Area'),
            TextFormField(
              controller: _areaController,
              textCapitalization: TextCapitalization.words,
              style: _textStyle(size: 14),
              decoration: ContactUsStyles.inputDecoration(
                context: context,
                hintText: 'Enter your area or location',
                prefixIcon: Icons.location_on_outlined,
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Area or location is required'
                  : null,
            ),
            SizedBox(height: _h(16)),

            _buildLabel('Message'),
            TextFormField(
              controller: _messageController,
              maxLines: 4,
              style: _textStyle(size: 14),
              decoration: ContactUsStyles.inputDecoration(
                context: context,
                hintText: 'Describe your grievance in detail',
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Please enter your message'
                  : null,
            ),
            SizedBox(height: _h(22)),

            SizedBox(
              width: double.infinity,
              height: _h(50),
              child: ElevatedButton(
                style: ContactUsStyles.submitButtonStyle,
                onPressed: _isSubmitting ? null : _submitForm,
                child: _isSubmitting
                    ? SizedBox(
                        width: _w(20),
                        height: _w(20),
                        child: const CircularProgressIndicator(
                          strokeWidth: 2.2,
                          color: Colors.white,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Submit Grievance',
                            style: _textStyle(
                              size: 15,
                              weight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: _w(8)),
                          Icon(
                            Icons.arrow_forward_rounded,
                            size: _sp(18),
                            color: Colors.white,
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: _h(8)),
      child: Text(
        text,
        style: _textStyle(
          size: 13,
          weight: FontWeight.w600,
          color: AppColors.primaryText,
        ),
      ),
    );
  }

  Widget _buildFooterSecurityNote() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.lock_outline_rounded,
          size: _sp(15),
          color: ContactUsStyles.brandNavy,
        ),
        SizedBox(width: _w(6)),
        Text(
          'Your details are encrypted and handled confidentially.',
          style: _textStyle(size: 12, color: AppColors.secondaryText),
        ),
      ],
    );
  }
}
