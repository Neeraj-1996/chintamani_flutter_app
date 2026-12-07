import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_fonts.dart';
import 'grievance_styles.dart';

class GrievanceScreen extends StatefulWidget {
  const GrievanceScreen({super.key});

  @override
  State<GrievanceScreen> createState() => _GrievanceScreenState();
}

class _GrievanceScreenState extends State<GrievanceScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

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

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitGrievance() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);
    // Replace with your ApiClient().dio.post(ApiEndpoints.submitGrievance, data: ...)
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;

    setState(() => _isSubmitting = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Grievance submitted successfully. Our team will contact you soon.',
        ),
        backgroundColor: GrievanceStyles.brandNavy,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GrievanceStyles.pageBg,
      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            size: _sp(18),
            color: AppColors.primaryText,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Grievance',
          style: _textStyle(
            size: 17,
            weight: FontWeight.w700,
            color: AppColors.primaryText,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: _w(16), vertical: _h(20)),
          child: Column(
            children: [
              _buildHeroSection(),
              SizedBox(height: _h(22)),
              _buildFormCard(),
              SizedBox(height: _h(16)),
              _buildFooterBanner(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Column(
      children: [
        Container(
          width: _w(68),
          height: _w(68),
          decoration: GrievanceStyles.headerIconCircle,
          child: Icon(
            Icons.support_agent_rounded,
            size: _sp(32),
            color: GrievanceStyles.brandNavy,
          ),
        ),
        SizedBox(height: _h(16)),
        Text(
          "We're Here to Help",
          style: _textStyle(
            size: 20,
            weight: FontWeight.w800,
            color: AppColors.primaryText,
          ),
        ),
        SizedBox(height: _h(6)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: _w(20)),
          child: Text(
            'Have a concern or complaint? Share your details below, and our support team will assist you.',
            style: _textStyle(size: 13, color: AppColors.secondaryText),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildFormCard() {
    return Container(
      padding: EdgeInsets.all(_w(18)),
      decoration: GrievanceStyles.formCard,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFieldLabel('Full Name'),
            TextFormField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              style: _textStyle(size: 14),
              decoration: GrievanceStyles.inputDecoration(
                context: context,
                hintText: 'Enter your full name',
                prefixIcon: Icons.person_outline_rounded,
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Full name is required'
                  : null,
            ),
            SizedBox(height: _h(16)),

            _buildFieldLabel('Email Address'),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              style: _textStyle(size: 14),
              decoration: GrievanceStyles.inputDecoration(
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

            _buildFieldLabel('Phone Number'),
            _buildPhoneField(),
            SizedBox(height: _h(16)),

            _buildFieldLabel('Subject'),
            TextFormField(
              controller: _subjectController,
              style: _textStyle(size: 14),
              decoration: GrievanceStyles.inputDecoration(
                context: context,
                hintText: 'Enter grievance subject',
                prefixIcon: Icons.notes_rounded,
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Subject is required'
                  : null,
            ),
            SizedBox(height: _h(16)),

            _buildFieldLabel('Message'),
            TextFormField(
              controller: _messageController,
              maxLines: 4,
              style: _textStyle(size: 14),
              decoration: GrievanceStyles.inputDecoration(
                context: context,
                hintText: 'Describe your concern in detail',
                prefixIcon: Icons.edit_note_rounded,
                isMultiline: true,
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Please describe your concern'
                  : null,
            ),
            SizedBox(height: _h(22)),

            SizedBox(
              width: double.infinity,
              height: _h(50),
              child: ElevatedButton(
                style: GrievanceStyles.submitButtonStyle,
                onPressed: _isSubmitting ? null : _submitGrievance,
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
                            Icons.send_outlined,
                            size: _sp(17),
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

  Widget _buildFieldLabel(String text) {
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

  Widget _buildPhoneField() {
    return Container(
      decoration: GrievanceStyles.phoneFieldContainer,
      padding: EdgeInsets.symmetric(horizontal: _w(12)),
      child: Row(
        children: [
          Icon(
            Icons.phone_android_rounded,
            size: _sp(18),
            color: AppColors.secondaryText,
          ),
          SizedBox(width: _w(10)),
          Text(
            '+91',
            style: _textStyle(
              size: 14,
              weight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
          Container(
            height: _h(20),
            width: 1,
            margin: EdgeInsets.symmetric(horizontal: _w(10)),
            color: AppColors.borderColor,
          ),
          Expanded(
            child: TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
              style: _textStyle(size: 14),
              decoration: InputDecoration(
                hintText: 'Enter your mobile number',
                hintStyle: _textStyle(size: 13, color: AppColors.secondaryText),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: _h(14)),
              ),
              validator: (v) {
                if (v == null || v.trim().length != 10) {
                  return 'Enter a valid 10-digit mobile number';
                }
                return null;
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterBanner() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: _w(14), vertical: _h(14)),
      decoration: GrievanceStyles.footerNoticeBox,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.verified_user_outlined,
            size: _sp(20),
            color: GrievanceStyles.brandNavy,
          ),
          SizedBox(width: _w(12)),
          Expanded(
            child: Text(
              'Your grievance will be handled with care. Our team will review your request and get back to you.',
              style: _textStyle(size: 12, color: AppColors.secondaryText),
            ),
          ),
        ],
      ),
    );
  }
}
