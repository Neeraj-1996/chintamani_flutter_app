class HomeDashboardData {
  const HomeDashboardData({
    required this.loanType,
    required this.referenceId,
    required this.loanAmount,
    required this.applicationDate,
    required this.tenureMonths,
    required this.monthlyEmi,
    this.paidEmiCount,
    required this.currentStep,
    required this.totalSteps,
    required this.statusLabel,
    required this.aprRate,
    required this.completionPercentage,
    required this.journeyStatusText,
    required this.underwritingNote,
    required this.milestones,
    required this.requiredDocTitle,
    required this.requiredDocSubtitle,
    required this.rmName,
    required this.documentsUploaded,
  });

  final String loanType;
  final String referenceId;
  final String loanAmount;
  final String applicationDate;
  final int tenureMonths;
  final String monthlyEmi;
  final int? paidEmiCount;
  final int currentStep;
  final int totalSteps;
  final String statusLabel;
  final String aprRate;
  final int completionPercentage;
  final String journeyStatusText;
  final String underwritingNote;
  final List<LoanMilestoneItem> milestones;
  final String requiredDocTitle;
  final String requiredDocSubtitle;
  final String rmName;
  final bool documentsUploaded;

  int? get emiCompletionPercentage {
    final paid = paidEmiCount;
    if (paid == null || tenureMonths <= 0) return null;

    return ((paid.clamp(0, tenureMonths) / tenureMonths) * 100).round();
  }

  // -------------------------------------------------------------------------
  // JSON Mapping
  // -------------------------------------------------------------------------
  factory HomeDashboardData.fromJson(Map<String, dynamic> json) {
    return HomeDashboardData(
      loanType: json['loan_type'] ?? 'PERSONAL LOAN',
      referenceId: json['reference_id'] ?? 'CFL-demo',
      loanAmount:
          (json['loan_amount'] ?? json['approved_limit_amount'] ?? '₹ 3,50,000')
              .toString(),
      applicationDate: _formatApplicationDate(
        json['created_at'] ?? json['application_date'],
      ),
      tenureMonths:
          int.tryParse(
            (json['tenure_month'] ?? json['tenure_months'] ?? 24).toString(),
          ) ??
          24,
      monthlyEmi: json['monthly_emi'] ?? '₹17,250/mo',
      paidEmiCount: _parseEmiPaidCount(json),
      currentStep: json['current_step'] ?? 3,
      totalSteps: json['total_steps'] ?? 5,
      statusLabel: json['status_label'] ?? 'In Processing',
      aprRate: json['apr_rate'] ?? json['interest_rate'] ?? '5%',
      completionPercentage: json['completion_percentage'] ?? 67,
      journeyStatusText: json['journey_status_text'] ?? 'PROCESSING',
      underwritingNote: json['underwriting_note'] ?? 'Great! Your loan application is currently under review by our senior underwriting desk.',

      milestones: (json['milestones'] as List<dynamic>? ?? [])
          .map((e) => LoanMilestoneItem.fromJson(Map<String, dynamic>.from(e)))
          .toList(),

      requiredDocTitle:
          json['required_doc_title'] ?? '3-Month Bank Statement (PDF)',

      requiredDocSubtitle: json['required_doc_subtitle'] ?? 'Upload your latest 3-Month Bank Statement (PDF) to fast-track your final sanction limit.',

      rmName: json['rm_name'] ?? 'Priya Mehta',

      documentsUploaded:
          json['LoanDocuments'] == 1 ||
          json['LoanDocuments']?.toString() == '1' ||
          json['documents_uploaded'] == true,
    );
  }

  // -------------------------------------------------------------------------
  // Loan Status API Response Mapping
  // -------------------------------------------------------------------------
  factory HomeDashboardData.fromLoanStatusResponse(
    Map<String, dynamic> json, {
    required String loanType,
    String? savedOrderId,
  }) {
    final fallback = mockFallback();

    final status = (json['Loan_Status']?.toString() ?? 'Unknown').trim();
    final normalizedStatus = status.toLowerCase();
    final displayStatus = switch (normalizedStatus) {
      'sent_fi' => 'Processing',
      'sanction' => 'Approved',
      _ => status,
    };
    final rawLoanAmount = num.tryParse(json['loan_amount']?.toString() ?? '');
    final rawTenureMonths = json['tenure_month'] ?? json['tenure_months'];
    final tenureMonths = int.tryParse(rawTenureMonths?.toString() ?? '') ?? 0;
    final rawInterestRate = json['apr_rate'] ?? json['interest_rate'];

    // Map API status to application step
    final currentStep = switch (normalizedStatus) {
      'applied' => 1,
      'pending' => 2,
      'verify' => 3,
      'processing' => 4,
      'sent_fi' => 4,
      'approved' => 5,
      'sanction' => 5,
      'disbursed' => 6,
      _ => 0,
    };

    const totalSteps = 6;

    // Milestone titles
    const milestoneTitles = [
      'Loan Applied',
      'Loan Pending',
      'Loan Verified',
      'Loan Processing',
      'Loan Approved',
      'Loan Disbursed',
    ];

    // Milestone descriptions
    const milestoneDescriptions = [
      'Your loan application has been received.',
      'Your loan application is waiting for review.',
      'Your loan details are currently under verification.',
      'Our team is processing your loan application.',
      'Your loan application has been approved.',
      'Your loan amount has been disbursed.',
    ];

    // Generate milestones dynamically
    final milestones = List<LoanMilestoneItem>.generate(totalSteps, (index) {
      final isDisbursed = normalizedStatus == 'disbursed';

      final state = isDisbursed
          ? MilestoneState.completed
          : index < currentStep - 1
          ? MilestoneState.completed
          : index == currentStep - 1
          ? MilestoneState.active
          : MilestoneState.pending;

      return LoanMilestoneItem(
        title: milestoneTitles[index],

        timestamp: state == MilestoneState.completed
            ? 'Completed'
            : state == MilestoneState.active
            ? displayStatus.toUpperCase()
            : 'Pending',

        description: milestoneDescriptions[index],
        state: state,
      );
    });

    // Document upload status
    final documentsUploaded =
        json['LoanDocuments'] == 1 ||
        json['LoanDocuments']?.toString() == '1' ||
        json['LoanDocuments'] == true;

    // API Order ID
    final apiOrderId = json['Order_ID']?.toString();

    // Normalize loan type
    final normalizedLoanType = switch (loanType.toLowerCase()) {
      'personalloan' => 'PERSONAL LOAN',
      'laploan' => 'LOAN AGAINST PROPERTY',
      _ => loanType.toUpperCase(),
    };

    return HomeDashboardData(
      loanType: normalizedLoanType,

      referenceId: apiOrderId?.isNotEmpty == true
          ? apiOrderId!
          : (savedOrderId?.isNotEmpty == true
                ? savedOrderId!
                : fallback.referenceId),

      applicationDate: _formatApplicationDate(json['created_at']),
      loanAmount: rawLoanAmount == null
          ? '—'
          : '₹ ${rawLoanAmount.toStringAsFixed(0)}',
      tenureMonths: tenureMonths,
      monthlyEmi: json['monthly_emi']?.toString() ?? '—',
      paidEmiCount: _parseEmiPaidCount(json),

      currentStep: currentStep,
      totalSteps: totalSteps,

      statusLabel: displayStatus,
      aprRate: _formatInterestRate(rawInterestRate),

      completionPercentage: normalizedStatus == 'sanction'
          ? 95
          : currentStep > 0
          ? ((currentStep / totalSteps) * 100).round()
          : 0,

      journeyStatusText: displayStatus.toUpperCase(),

      underwritingNote: 'Your loan application status is $displayStatus.',

      milestones: milestones,

      requiredDocTitle: documentsUploaded
          ? 'Documents Submitted'
          : fallback.requiredDocTitle,

      requiredDocSubtitle: documentsUploaded
          ? 'Your loan documents have been received.'
          : fallback.requiredDocSubtitle,

      rmName: fallback.rmName,
      documentsUploaded: documentsUploaded,
    );
  }

  // -------------------------------------------------------------------------
  // Mock Fallback Data
  // -------------------------------------------------------------------------
  static HomeDashboardData mockFallback() {
    return const HomeDashboardData(
      loanType: 'PERSONAL LOAN',
      referenceId: 'CFL-2025-894102',
      applicationDate: '12 Oct 2025',
      loanAmount: '₹ 3,50,000',
      tenureMonths: 24,
      monthlyEmi: '₹17,250/mo',
      currentStep: 3,
      totalSteps: 5,
      statusLabel: 'In Processing',
      aprRate: '5%',
      completionPercentage: 67,
      journeyStatusText: 'PROCESSING',

      underwritingNote: 'Great! Your loan application is currently under review by our senior underwriting desk.',

      milestones: [
        LoanMilestoneItem(
          title: 'Loan Applied',
          timestamp: '12 Oct, 10:30 AM',
          description: 'Application parameters and digital KYC received.',
          state: MilestoneState.completed,
        ),

        LoanMilestoneItem(
          title: 'Loan Verified',
          timestamp: '12 Oct, 02:15 PM',
          description:
              'Automated credit score analysis and CIBIL score > 780 passed.',
          state: MilestoneState.completed,
        ),

        LoanMilestoneItem(
          title: 'Loan Processing',
          timestamp: 'IN REVIEW',
          description: 'Underwriter Review in Progress by credit desk.',
          estimatedCompletion: 'Est. completion in 2 hrs',
          state: MilestoneState.active,
        ),

        LoanMilestoneItem(
          title: 'Loan Approved',
          timestamp: 'Pending',
          description: 'Digital loan sanction letter & e-sign generation.',
          state: MilestoneState.pending,
        ),

        LoanMilestoneItem(
          title: 'Loan Disbursed',
          timestamp: 'Pending',
          description: 'Direct credit to HDFC Bank A/c ending with **4019.',
          state: MilestoneState.pending,
        ),
      ],

      requiredDocTitle: '3-Month Bank Statement (PDF)',

      requiredDocSubtitle: 'Upload your latest 3-Month Bank Statement (PDF) to fast-track your final sanction limit.',

      rmName: 'Priya Mehta',
      documentsUploaded: false,
    );
  }

  static String _formatApplicationDate(dynamic value) {
    final date = DateTime.tryParse(value?.toString() ?? '');
    if (date == null) return '—';

    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final localDate = date.toLocal();
    return '${localDate.day} ${months[localDate.month - 1]} ${localDate.year}';
  }

  static String _formatInterestRate(dynamic value) {
    final rate = value?.toString().trim();
    if (rate == null || rate.isEmpty) return '5%';
    return rate.endsWith('%') ? rate : '$rate%';
  }

  static int? _parseEmiPaidCount(Map<String, dynamic> json) {
    final value =
        json['paid_emi_count'] ??
        json['emi_paid_count'] ??
        json['paid_installments'];
    return int.tryParse(value?.toString() ?? '');
  }
}

// ---------------------------------------------------------------------------
// Milestone State
// ---------------------------------------------------------------------------
enum MilestoneState { completed, active, pending }

// ---------------------------------------------------------------------------
// Loan Milestone Model
// ---------------------------------------------------------------------------
class LoanMilestoneItem {
  const LoanMilestoneItem({
    required this.title,
    required this.timestamp,
    required this.description,
    required this.state,
    this.estimatedCompletion,
  });

  final String title;
  final String timestamp;
  final String description;
  final MilestoneState state;
  final String? estimatedCompletion;

  factory LoanMilestoneItem.fromJson(Map<String, dynamic> json) {
    final stateStr = (json['state'] ?? 'pending').toString().toLowerCase();

    final state = stateStr == 'completed'
        ? MilestoneState.completed
        : stateStr == 'active'
        ? MilestoneState.active
        : MilestoneState.pending;

    return LoanMilestoneItem(
      title: json['title'] ?? '',
      timestamp: json['timestamp'] ?? 'Pending',
      description: json['description'] ?? '',
      state: state,
      estimatedCompletion: json['estimated_completion'],
    );
  }
}
