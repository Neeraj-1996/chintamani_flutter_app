import 'package:material_ui/material_ui.dart';
import 'package:file_picker/file_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/routes/app_routes.dart';
import '../review_model/loan_journey_app_bar.dart';
import '../../repositories/document_repository.dart';
import 'financial_document_styles.dart';
import 'financial_document_models.dart';
import 'widgets/financial_document_bottom_bar.dart';
import 'widgets/financial_document_header.dart';
import 'widgets/financial_document_summary_card.dart';
import 'widgets/financial_document_upload_section.dart';
import 'widgets/protected_documents_card.dart';
import 'widgets/required_documents_checklist.dart';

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
      final userName = preferences.getString('user_name') ?? '';
      final uploadId = DateTime.now().toUtc().microsecondsSinceEpoch.toString();
      await _documentRepository.uploadFinancialDocuments(
        salarySlip1: salarySlip1.bytes,
        salarySlip1Name: _createUploadFileName(
          userName,
          'salaryslip1',
          uploadId,
        ),
        salarySlip2: salarySlip2.bytes,
        salarySlip2Name: _createUploadFileName(
          userName,
          'salaryslip2',
          uploadId,
        ),
        salarySlip3: salarySlip3.bytes,
        salarySlip3Name: _createUploadFileName(
          userName,
          'salaryslip3',
          uploadId,
        ),
        bankStatement: bankStatement.bytes,
        bankStatementName: _createUploadFileName(
          userName,
          'bankstatement',
          uploadId,
        ),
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

  String _createUploadFileName(
    String userName,
    String documentType,
    String uploadId,
  ) {
    final safeUserName = userName.replaceAll(RegExp(r'[^A-Za-z0-9]'), '');
    final filePrefix = safeUserName.isEmpty ? 'user' : safeUserName;
    return '$filePrefix$documentType$uploadId.pdf';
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
            const FinancialDocumentProgressHeader(),
            SizedBox(height: AppDimensions.height(context, 14)),
            const FinancialDocumentHeroBanner(),
            SizedBox(height: AppDimensions.height(context, 16)),
            FinancialDocumentSummaryCard(
              uploadedCount: _totalUploadedCount,
              salarySlip1Uploaded: _salarySlip1 != null,
              salarySlip2Uploaded: _salarySlip2 != null,
              salarySlip3Uploaded: _salarySlip3 != null,
              bankStatementUploaded: _bankStatement != null,
            ),
            SizedBox(height: AppDimensions.height(context, 16)),
            FinancialDocumentUploadSection(
              bankStatement: _bankStatement,
              bankStatementError: _slotErrors[FinancialDocSlot.bankStatement],
              salarySlips: [
                FinancialSalarySlip(
                  slot: FinancialDocSlot.salarySlip1,
                  title: 'Salary Slip 1 (Latest Month)',
                  subtitle: 'Required for salary credits',
                  file: _salarySlip1,
                  error: _slotErrors[FinancialDocSlot.salarySlip1],
                ),
                FinancialSalarySlip(
                  slot: FinancialDocSlot.salarySlip2,
                  title: 'Salary Slip 2 (Previous Month)',
                  subtitle: 'Required for salary credits',
                  file: _salarySlip2,
                  error: _slotErrors[FinancialDocSlot.salarySlip2],
                ),
                FinancialSalarySlip(
                  slot: FinancialDocSlot.salarySlip3,
                  title: 'Salary Slip 3 (2 Months Ago)',
                  subtitle: 'Required for salary credits',
                  file: _salarySlip3,
                  error: _slotErrors[FinancialDocSlot.salarySlip3],
                ),
              ],
              onPickPdf: _pickPdfForSlot,
            ),
            SizedBox(height: AppDimensions.height(context, 18)),
            ProtectedDocumentsCard(
              salaryPasswordController: _salaryPasswordController,
              bankPasswordController: _bankPasswordController,
              obscureSalaryPassword: _obscureSalaryPassword,
              obscureBankPassword: _obscureBankPassword,
              onToggleSalaryPassword: () => setState(
                () => _obscureSalaryPassword = !_obscureSalaryPassword,
              ),
              onToggleBankPassword: () =>
                  setState(() => _obscureBankPassword = !_obscureBankPassword),
            ),
            SizedBox(height: AppDimensions.height(context, 16)),
            RequiredDocumentsChecklist(
              salarySlipsUploadedCount: _salarySlipsUploadedCount,
              bankStatementUploaded: _bankStatement != null,
            ),
            SizedBox(height: AppDimensions.height(context, 20)),
          ],
        ),
      ),
      bottomNavigationBar: FinancialDocumentBottomBar(
        uploadedCount: _totalUploadedCount,
        isSubmitting: _isSubmitting,
        onSubmit: _onSubmitDocuments,
      ),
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
}
