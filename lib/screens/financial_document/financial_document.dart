import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:file_picker/file_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/network/api_exception.dart';
import '../../core/routes/app_routes.dart';
import '../../core/widgets/app_text_form_field.dart';
import '../review_model/loan_journey_app_bar.dart';
import '../../repositories/document_repository.dart';
import 'financial_document_styles.dart';

enum FinancialDocSlot { bankStatement, salarySlip1, salarySlip2, salarySlip3 }

class PickedPdfInfo {
  const PickedPdfInfo({
    required this.name,
    required this.sizeInBytes,
    required this.bytes,
  });

  final String name;
  final int sizeInBytes;
  final Uint8List bytes;

  String get formattedSize {
    final mb = sizeInBytes / 1000000;
    if (mb >= 1) {
      return '${mb.toStringAsFixed(1)} MB';
    }
    final kb = (sizeInBytes / 1000).round();
    return '$kb KB';
  }
}

class FinancialDocumentScreen extends StatefulWidget {
  const FinancialDocumentScreen({super.key});

  @override
  State<FinancialDocumentScreen> createState() =>
      _FinancialDocumentScreenState();
}

class _FinancialDocumentScreenState extends State<FinancialDocumentScreen> {
  static const int _maxPdfBytes = 2500000;

  // Document states (all start empty with placeholders)
  PickedPdfInfo? _bankStatement;
  PickedPdfInfo? _salarySlip1;
  PickedPdfInfo? _salarySlip2;
  PickedPdfInfo? _salarySlip3;

  // Field-level error messages (e.g. > 2.5 MB)
  final Map<FinancialDocSlot, String?> _slotErrors = {};

  // Password controllers (empty so only placeholders show)
  final _salaryPasswordController = TextEditingController();
  final _bankPasswordController = TextEditingController();
  final DocumentRepository _documentRepository = DocumentRepository();

  bool _obscureSalaryPassword = true;
  bool _obscureBankPassword = true;
  bool _isSubmitting = false;

  int get _salarySlipsUploadedCount {
    int count = 0;
    if (_salarySlip1 != null) count++;
    if (_salarySlip2 != null) count++;
    if (_salarySlip3 != null) count++;
    return count;
  }

  int get _totalUploadedCount =>
      _salarySlipsUploadedCount + (_bankStatement != null ? 1 : 0);

  int get _completionPercentage => ((_totalUploadedCount / 4) * 100).round();

  bool get _isReadyToSubmit => _totalUploadedCount == 4;

  @override
  void dispose() {
    _salaryPasswordController.dispose();
    _bankPasswordController.dispose();
    super.dispose();
  }

  Future<void> _pickPdfForSlot(FinancialDocSlot slot) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['pdf'],
      withData: true,
    );
    if (result == null || result.files.isEmpty || !mounted) return;
    final file = result.files.single;
    if (file.size > _maxPdfBytes) {
      _showOversizedPdfError(slot);
      return;
    }

    final bytes = file.bytes;
    if (bytes == null || bytes.isEmpty) {
      setState(() {
        _slotErrors[slot] =
            'Could not read the selected PDF. Please try again.';
      });
      return;
    }
    onFileSelected(
      slot,
      PickedPdfInfo(name: file.name, sizeInBytes: bytes.length, bytes: bytes),
    );
  }

  void _showOversizedPdfError(FinancialDocSlot slot) {
    const message =
        'PDF must be 2.5 MB or smaller. Please choose a smaller file.';
    setState(() {
      _setSlotFile(slot, null);
      _slotErrors[slot] = message;
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text(message)));
  }

  // Call this method from your file picker callback to enforce the 2.5 MB limit inline
  void onFileSelected(FinancialDocSlot slot, PickedPdfInfo file) {
    if (file.sizeInBytes > _maxPdfBytes) {
      _showOversizedPdfError(slot);
      return;
    }

    setState(() {
      _setSlotFile(slot, file);
      _slotErrors[slot] = null;
    });
  }

  void _setSlotFile(FinancialDocSlot slot, PickedPdfInfo? file) {
    switch (slot) {
      case FinancialDocSlot.bankStatement:
        _bankStatement = file;
        break;
      case FinancialDocSlot.salarySlip1:
        _salarySlip1 = file;
        break;
      case FinancialDocSlot.salarySlip2:
        _salarySlip2 = file;
        break;
      case FinancialDocSlot.salarySlip3:
        _salarySlip3 = file;
        break;
    }
  }

  Future<void> _onSubmitDocuments() async {
    if (_isSubmitting) return;

    if (!_isReadyToSubmit) {
      setState(() {
        if (_bankStatement == null &&
            _slotErrors[FinancialDocSlot.bankStatement] == null) {
          _slotErrors[FinancialDocSlot.bankStatement] =
              'Please upload your 6-month bank e-Statement PDF.';
        }
        if (_salarySlip1 == null &&
            _slotErrors[FinancialDocSlot.salarySlip1] == null) {
          _slotErrors[FinancialDocSlot.salarySlip1] =
              'File is required (Max 2.5 MB).';
        }
        if (_salarySlip2 == null &&
            _slotErrors[FinancialDocSlot.salarySlip2] == null) {
          _slotErrors[FinancialDocSlot.salarySlip2] =
              'File is required (Max 2.5 MB).';
        }
        if (_salarySlip3 == null &&
            _slotErrors[FinancialDocSlot.salarySlip3] == null) {
          _slotErrors[FinancialDocSlot.salarySlip3] =
              'File is required (Max 2.5 MB).';
        }
      });
      return;
    }

    final bankStatement = _bankStatement!;
    final salarySlip1 = _salarySlip1!;
    final salarySlip2 = _salarySlip2!;
    final salarySlip3 = _salarySlip3!;
    setState(() => _isSubmitting = true);
    try {
      final preferences = await SharedPreferences.getInstance();
      final phone = preferences.getString('phoneNo') ?? '';
      if (phone.isEmpty) {
        throw ApiException(
          'Phone number is missing. Please verify your number.',
        );
      }

      await _documentRepository.uploadFinancialDocuments(
        phone: phone,
        salarySlip1: salarySlip1.bytes,
        salarySlip1Name: salarySlip1.name,
        salarySlip2: salarySlip2.bytes,
        salarySlip2Name: salarySlip2.name,
        salarySlip3: salarySlip3.bytes,
        salarySlip3Name: salarySlip3.name,
        bankStatement: bankStatement.bytes,
        bankStatementName: bankStatement.name,
        bankStatementPin: _bankPasswordController.text.trim(),
        salarySlipPin: _salaryPasswordController.text.trim(),
      );

      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.home,
        (route) => false,
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.toString())));
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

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
            _buildStepProgressHeader(context),
            SizedBox(height: AppDimensions.height(context, 14)),
            _buildHeroBanner(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildYourDocumentsSummaryCard(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildBankStatementCard(context),
            SizedBox(height: AppDimensions.height(context, 18)),
            _buildMonthlyIncomeProofSection(context),
            SizedBox(height: AppDimensions.height(context, 18)),
            _buildProtectedDocumentsCard(context),
            SizedBox(height: AppDimensions.height(context, 16)),
            _buildRequiredChecklistCard(context),
            SizedBox(height: AppDimensions.height(context, 20)),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomActionArea(context),
    );
  }

  // ==================== APP BAR ====================
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return LoanJourneyAppBar(
      backIcon: Icons.arrow_back,
      backIconColor: AppColors.primaryText,
      backIconSize: AppDimensions.width(context, 20),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'STEP 4 OF 5',
                style: FinancialDocumentStyles.appBarEyebrow(context),
              ),
              SizedBox(width: AppDimensions.width(context, 6)),
              Icon(
                Icons.verified_user_outlined,
                size: AppDimensions.width(context, 11),
                color: AppColors.blueChinta,
              ),
              SizedBox(width: AppDimensions.width(context, 2)),
              Text(
                '256-Bit SSL',
                style: FinancialDocumentStyles.appBarEyebrow(context),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 2)),
          Text(
            'Financial Document Studio',
            style: FinancialDocumentStyles.appBarTitle(context),
          ),
        ],
      ),
      actions: [
        CircleAvatar(
          radius: AppDimensions.width(context, 16),
          backgroundColor: AppColors.blueChinta,
          child: Icon(
            Icons.person_outline,
            color: AppColors.white,
            size: AppDimensions.width(context, 18),
          ),
        ),
        SizedBox(width: AppDimensions.width(context, 16)),
      ],
      showDivider: true,
    );
  }

  // ==================== STEP PROGRESS HEADER ====================
  Widget _buildStepProgressHeader(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.width(context, 10),
                vertical: AppDimensions.height(context, 5),
              ),
              decoration: FinancialDocumentStyles.stepPillDecoration(context),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: AppDimensions.width(context, 6),
                    height: AppDimensions.width(context, 6),
                    decoration: const BoxDecoration(
                      color: AppColors.blueChinta,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: AppDimensions.width(context, 6)),
                  Text(
                    'STEP 6 OF 6 • INCOME VERIFICATION',
                    style: FinancialDocumentStyles.stepBadgeText(context),
                  ),
                ],
              ),
            ),
            Text(
              '80% Complete',
              style: FinancialDocumentStyles.stepPercentText(context),
            ),
          ],
        ),
        SizedBox(height: AppDimensions.height(context, 8)),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: 0.8,
            minHeight: AppDimensions.height(context, 5),
            backgroundColor: AppColors.badgeBackground,
            valueColor: const AlwaysStoppedAnimation<Color>(
              AppColors.blueChinta,
            ),
          ),
        ),
      ],
    );
  }

  // ==================== HERO BANNER ====================
  Widget _buildHeroBanner(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 18)),
      decoration: FinancialDocumentStyles.heroCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 10),
                  vertical: AppDimensions.height(context, 4),
                ),
                decoration: FinancialDocumentStyles.heroPillDecoration(context),
                child: Text(
                  'LOAN APPLICATION',
                  style: FinancialDocumentStyles.heroBadgeText(context),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 10),
                  vertical: AppDimensions.height(context, 4),
                ),
                decoration: FinancialDocumentStyles.heroPillDecoration(context),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.shield_outlined,
                      size: AppDimensions.width(context, 12),
                      color: AppColors.white,
                    ),
                    SizedBox(width: AppDimensions.width(context, 4)),
                    Text(
                      '100% Encrypted',
                      style: FinancialDocumentStyles.heroBadgeText(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Let’s complete\nyour financial\nprofile',
                      style: FinancialDocumentStyles.heroTitle(context),
                    ),
                    SizedBox(height: AppDimensions.height(context, 8)),
                    Text(
                      'Upload your income documents to move one step closer to instant disbursement.',
                      style: FinancialDocumentStyles.heroSubtitle(context),
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 12)),
              Container(
                width: AppDimensions.width(context, 88),
                height: AppDimensions.width(context, 88),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(
                    AppDimensions.width(context, 16),
                  ),
                  border: Border.all(
                    color: AppColors.white.withValues(alpha: 0.22),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.picture_as_pdf_outlined,
                      color: AppColors.white,
                      size: AppDimensions.width(context, 30),
                    ),
                    SizedBox(height: AppDimensions.height(context, 6)),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppDimensions.width(context, 8),
                        vertical: AppDimensions.height(context, 2),
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'PDF ONLY',
                        style: FinancialDocumentStyles.stepBadgeText(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          Divider(height: 1, color: AppColors.white.withValues(alpha: 0.18)),
          SizedBox(height: AppDimensions.height(context, 10)),
          Row(
            children: [
              Icon(
                Icons.bolt_outlined,
                size: AppDimensions.width(context, 15),
                color: AppColors.white,
              ),
              SizedBox(width: AppDimensions.width(context, 6)),
              Expanded(
                child: Text(
                  'Automated instant parsing in < 30 seconds',
                  style: FinancialDocumentStyles.heroFooterText(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==================== YOUR DOCUMENTS SUMMARY CARD ====================
  Widget _buildYourDocumentsSummaryCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: FinancialDocumentStyles.cardDecoration(context),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Documents',
                      style: FinancialDocumentStyles.sectionTitle(context),
                    ),
                    SizedBox(height: AppDimensions.height(context, 3)),
                    Text(
                      '$_totalUploadedCount of 4 items verified and ready',
                      style: FinancialDocumentStyles.sectionSubtitle(context),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: AppDimensions.width(context, 46),
                height: AppDimensions.width(context, 46),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: _totalUploadedCount / 4,
                      strokeWidth: 4,
                      backgroundColor: AppColors.lightblue,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.blueChinta,
                      ),
                    ),
                    Text(
                      '$_completionPercentage%',
                      style: FinancialDocumentStyles.stepBadgeText(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          Row(
            children: [
              Expanded(
                child: _buildMiniStatusTile(
                  context,
                  label: 'Salary Slip 01',
                  isUploaded: _salarySlip1 != null,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: _buildMiniStatusTile(
                  context,
                  label: 'Salary Slip 02',
                  isUploaded: _salarySlip2 != null,
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 10)),
          Row(
            children: [
              Expanded(
                child: _buildMiniStatusTile(
                  context,
                  label: 'Salary Slip 03',
                  isUploaded: _salarySlip3 != null,
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 10)),
              Expanded(
                child: _buildMiniStatusTile(
                  context,
                  label: 'Bank Statement',
                  isUploaded: _bankStatement != null,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMiniStatusTile(
    BuildContext context, {
    required String label,
    required bool isUploaded,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.width(context, 10),
        vertical: AppDimensions.height(context, 10),
      ),
      decoration: FinancialDocumentStyles.statusMiniTileDecoration(
        context,
        isUploaded: isUploaded,
      ),
      child: Row(
        children: [
          Container(
            width: AppDimensions.width(context, 22),
            height: AppDimensions.width(context, 22),
            decoration: BoxDecoration(
              color: isUploaded ? AppColors.blueChinta : AppColors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: isUploaded
                    ? AppColors.blueChinta
                    : AppColors.borderColor,
              ),
            ),
            child: Icon(
              isUploaded ? Icons.check : Icons.schedule,
              size: AppDimensions.width(context, 13),
              color: isUploaded ? AppColors.white : AppColors.secondaryText,
            ),
          ),
          SizedBox(width: AppDimensions.width(context, 8)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FinancialDocumentStyles.miniTileTitle(context),
                ),
                Text(
                  isUploaded ? 'Uploaded' : 'Pending',
                  style: FinancialDocumentStyles.miniTileStatus(
                    context,
                    isUploaded: isUploaded,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== BANK E-STATEMENT CARD ====================
  Widget _buildBankStatementCard(BuildContext context) {
    final error = _slotErrors[FinancialDocSlot.bankStatement];
    final isUploaded = _bankStatement != null;

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: FinancialDocumentStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: AppDimensions.width(context, 38),
                height: AppDimensions.width(context, 38),
                decoration: FinancialDocumentStyles.sectionIconDecoration(
                  context,
                ),
                child: Icon(
                  Icons.account_balance_outlined,
                  color: AppColors.blueChinta,
                  size: AppDimensions.width(context, 20),
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Latest 6-Month e-Statement',
                      style: FinancialDocumentStyles.sectionTitle(context),
                    ),
                    SizedBox(height: AppDimensions.height(context, 3)),
                    Text(
                      'Download your official e-Statement PDF directly from your netbanking app.',
                      style: FinancialDocumentStyles.sectionSubtitle(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 14)),
          GestureDetector(
            onTap: () => _pickPdfForSlot(FinancialDocSlot.bankStatement),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: AppDimensions.width(context, 16),
                vertical: AppDimensions.height(context, 22),
              ),
              decoration: FinancialDocumentStyles.uploadDropZoneDecoration(
                context,
                isUploaded: isUploaded,
                hasError: error != null,
              ),
              child: Column(
                children: [
                  Container(
                    width: AppDimensions.width(context, 44),
                    height: AppDimensions.width(context, 44),
                    decoration: const BoxDecoration(
                      color: AppColors.blueChinta,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isUploaded
                          ? Icons.check_circle_outline
                          : Icons.cloud_upload_outlined,
                      color: AppColors.white,
                      size: AppDimensions.width(context, 22),
                    ),
                  ),
                  SizedBox(height: AppDimensions.height(context, 12)),
                  Text(
                    isUploaded
                        ? '${_bankStatement!.name} (${_bankStatement!.formattedSize})'
                        : 'Upload PDF (e.g. HDFC_Statement_6M.pdf)',
                    textAlign: TextAlign.center,
                    style: FinancialDocumentStyles.dropZoneTitle(context),
                  ),
                  SizedBox(height: AppDimensions.height(context, 4)),
                  Text(
                    'PDF files only up to 2.5 MB • Official stamped e-Statements preferred',
                    textAlign: TextAlign.center,
                    style: FinancialDocumentStyles.dropZoneSubtitle(context),
                  ),
                  if (error != null) ...[
                    SizedBox(height: AppDimensions.height(context, 8)),
                    Text(
                      error,
                      textAlign: TextAlign.center,
                      style: FinancialDocumentStyles.errorText(context),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== MONTHLY INCOME PROOF (3 SALARY SLIPS) ====================
  Widget _buildMonthlyIncomeProofSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Monthly Income Proof',
          style: FinancialDocumentStyles.sectionTitle(context),
        ),
        SizedBox(height: AppDimensions.height(context, 2)),
        Text(
          'Upload your latest three salary payslips (Max 2.5 MB each)',
          style: FinancialDocumentStyles.sectionSubtitle(context),
        ),
        SizedBox(height: AppDimensions.height(context, 12)),
        _buildSalarySlipRow(
          context,
          slot: FinancialDocSlot.salarySlip1,
          title: 'Salary Slip 1 (Latest Month)',
          subtitle: 'Required for salary credits',
          file: _salarySlip1,
          error: _slotErrors[FinancialDocSlot.salarySlip1],
        ),
        SizedBox(height: AppDimensions.height(context, 10)),
        _buildSalarySlipRow(
          context,
          slot: FinancialDocSlot.salarySlip2,
          title: 'Salary Slip 2 (Previous Month)',
          subtitle: 'Required for salary credits',
          file: _salarySlip2,
          error: _slotErrors[FinancialDocSlot.salarySlip2],
        ),
        SizedBox(height: AppDimensions.height(context, 10)),
        _buildSalarySlipRow(
          context,
          slot: FinancialDocSlot.salarySlip3,
          title: 'Salary Slip 3 (2 Months Ago)',
          subtitle: 'Required for salary credits',
          file: _salarySlip3,
          error: _slotErrors[FinancialDocSlot.salarySlip3],
        ),
      ],
    );
  }

  Widget _buildSalarySlipRow(
    BuildContext context, {
    required FinancialDocSlot slot,
    required String title,
    required String subtitle,
    required PickedPdfInfo? file,
    required String? error,
  }) {
    final isUploaded = file != null;

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 14)),
      decoration: FinancialDocumentStyles.slipRowDecoration(
        context,
        isUploaded: isUploaded,
        hasError: error != null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 40),
                height: AppDimensions.width(context, 40),
                decoration: FinancialDocumentStyles.sectionIconDecoration(
                  context,
                ),
                child: Icon(
                  isUploaded
                      ? Icons.description
                      : Icons.picture_as_pdf_outlined,
                  color: AppColors.blueChinta,
                  size: AppDimensions.width(context, 20),
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            style: FinancialDocumentStyles.slipTitle(context),
                          ),
                        ),
                        if (isUploaded) ...[
                          SizedBox(width: AppDimensions.width(context, 5)),
                          Icon(
                            Icons.check_circle,
                            size: AppDimensions.width(context, 15),
                            color: AppColors.blueChinta,
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: AppDimensions.height(context, 3)),
                    Text(
                      isUploaded
                          ? '${file.name}  •  ${file.formattedSize}'
                          : subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FinancialDocumentStyles.slipMeta(context),
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 8)),
              isUploaded
                  ? OutlinedButton(
                      onPressed: () => _pickPdfForSlot(slot),
                      style: FinancialDocumentStyles.replaceButtonStyle(
                        context,
                      ),
                      child: Text(
                        'Replace',
                        style: FinancialDocumentStyles.actionBtnText(
                          context,
                          isPrimary: false,
                        ),
                      ),
                    )
                  : ElevatedButton(
                      onPressed: () => _pickPdfForSlot(slot),
                      style: FinancialDocumentStyles.addPdfButtonStyle(context),
                      child: Text(
                        '+ Add PDF',
                        style: FinancialDocumentStyles.actionBtnText(
                          context,
                          isPrimary: true,
                        ),
                      ),
                    ),
            ],
          ),
          if (error != null) ...[
            SizedBox(height: AppDimensions.height(context, 8)),
            Text(error, style: FinancialDocumentStyles.errorText(context)),
          ],
        ],
      ),
    );
  }

  // ==================== PROTECTED DOCUMENTS (PASSWORDS) ====================
  Widget _buildProtectedDocumentsCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: FinancialDocumentStyles.cardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: AppDimensions.width(context, 38),
                height: AppDimensions.width(context, 38),
                decoration: FinancialDocumentStyles.sectionIconDecoration(
                  context,
                ),
                child: Icon(
                  Icons.vpn_key_outlined,
                  color: AppColors.blueChinta,
                  size: AppDimensions.width(context, 19),
                ),
              ),
              SizedBox(width: AppDimensions.width(context, 12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Protected Documents',
                      style: FinancialDocumentStyles.sectionTitle(context),
                    ),
                    SizedBox(height: AppDimensions.height(context, 2)),
                    Text(
                      'Some of your PDF files may be password protected.',
                      style: FinancialDocumentStyles.sectionSubtitle(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 16)),

          // Salary Slip PDF Password (Optional)
          AppTextFormField(
            label: 'Salary Slip PDF Password (Optional)',
            hint: 'e.g. EMP1234 or DOB (DDMMYYYY)',
            controller: _salaryPasswordController,
            icon: Icons.lock_outline,
            obscureText: _obscureSalaryPassword,
            isRequired: false,
            suffixIcon: IconButton(
              icon: Icon(
                _obscureSalaryPassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: AppColors.secondaryText,
                size: AppDimensions.width(context, 19),
              ),
              onPressed: () => setState(
                () => _obscureSalaryPassword = !_obscureSalaryPassword,
              ),
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 14)),

          // Bank Statement PDF Password (Optional)
          AppTextFormField(
            label: 'Bank Statement PDF Password (Optional)',
            hint: 'e.g. First 4 letters + PAN/DOB',
            controller: _bankPasswordController,
            icon: Icons.lock_outline,
            obscureText: _obscureBankPassword,
            isRequired: false,
            suffixIcon: IconButton(
              icon: Icon(
                _obscureBankPassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: AppColors.secondaryText,
                size: AppDimensions.width(context, 19),
              ),
              onPressed: () =>
                  setState(() => _obscureBankPassword = !_obscureBankPassword),
            ),
          ),
          SizedBox(height: AppDimensions.height(context, 14)),

          Container(
            padding: EdgeInsets.all(AppDimensions.width(context, 12)),
            decoration: FinancialDocumentStyles.privacyNoticeDecoration(
              context,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  size: AppDimensions.width(context, 16),
                  color: AppColors.blueChinta,
                ),
                SizedBox(width: AppDimensions.width(context, 8)),
                Expanded(
                  child: Text(
                    'Your document passwords are used securely by our automated system strictly for processing and verification. Never stored in plain text.',
                    style: FinancialDocumentStyles.privacyText(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================== REQUIRED CHECKLIST CARD ====================
  Widget _buildRequiredChecklistCard(BuildContext context) {
    final slipsComplete = _salarySlipsUploadedCount == 3;
    final bankComplete = _bankStatement != null;

    return Container(
      padding: EdgeInsets.all(AppDimensions.width(context, 16)),
      decoration: FinancialDocumentStyles.checklistCardDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'REQUIRED CHECKLIST',
            style: FinancialDocumentStyles.checklistHeader(context),
          ),
          SizedBox(height: AppDimensions.height(context, 12)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '3 Consecutive Salary Slips',
                style: FinancialDocumentStyles.checklistItemLabel(context),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 10),
                  vertical: AppDimensions.height(context, 4),
                ),
                decoration: FinancialDocumentStyles.stepPillDecoration(context),
                child: Text(
                  '$_salarySlipsUploadedCount / 3 Added',
                  style: FinancialDocumentStyles.checklistChipText(
                    context,
                    isComplete: slipsComplete,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppDimensions.height(context, 10)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Latest 6 Months Bank Statement',
                style: FinancialDocumentStyles.checklistItemLabel(context),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.width(context, 10),
                  vertical: AppDimensions.height(context, 4),
                ),
                decoration: FinancialDocumentStyles.stepPillDecoration(context),
                child: Text(
                  bankComplete ? 'Added' : 'Pending',
                  style: FinancialDocumentStyles.checklistChipText(
                    context,
                    isComplete: bankComplete,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==================== BOTTOM SUBMIT BAR ====================
  Widget _buildBottomActionArea(BuildContext context) {
    final remaining = 4 - _totalUploadedCount;

    return Container(
      padding: EdgeInsets.fromLTRB(
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 10),
        AppDimensions.width(context, 16),
        AppDimensions.height(context, 16),
      ),
      decoration: FinancialDocumentStyles.bottomBarDecoration(),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: AppDimensions.width(context, 7),
                      height: AppDimensions.width(context, 7),
                      decoration: const BoxDecoration(
                        color: AppColors.blueChinta,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: AppDimensions.width(context, 6)),
                    Text(
                      '$_totalUploadedCount of 4 documents ready • $remaining left',
                      style: FinancialDocumentStyles.bottomStatusText(context),
                    ),
                  ],
                ),
                Text(
                  'Chintamani Finlease',
                  style: FinancialDocumentStyles.bottomBrandText(context),
                ),
              ],
            ),
            SizedBox(height: AppDimensions.height(context, 10)),
            SizedBox(
              width: double.infinity,
              height: AppDimensions.height(context, 50),
              child: ElevatedButton(
                onPressed: _isReadyToSubmit && !_isSubmitting
                    ? _onSubmitDocuments
                    : null,
                style: FinancialDocumentStyles.primarySubmitButtonStyle(
                  context,
                  isEnabled: _isReadyToSubmit && !_isSubmitting,
                ),
                child: _isSubmitting
                    ? SizedBox(
                        width: AppDimensions.width(context, 20),
                        height: AppDimensions.width(context, 20),
                        child: const CircularProgressIndicator(
                          color: AppColors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Submit Documents',
                            style: FinancialDocumentStyles.ctaButtonText(
                              context,
                            ),
                          ),
                          SizedBox(width: AppDimensions.width(context, 8)),
                          Icon(
                            Icons.arrow_forward,
                            size: AppDimensions.width(context, 18),
                            color: AppColors.white,
                          ),
                        ],
                      ),
              ),
            ),
            SizedBox(height: AppDimensions.height(context, 8)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: AppDimensions.width(context, 12),
                  color: AppColors.blueChinta,
                ),
                SizedBox(width: AppDimensions.width(context, 5)),
                Flexible(
                  child: Text(
                    'RBI Regulated NBFC Partner • 256-Bit SSL Protected Submission',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FinancialDocumentStyles.footerCaptionText(context),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
