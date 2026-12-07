class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://www.chintamanifinlease.com/api/v1/';

  static const String sendOtp = 'sendOtp';
  static const String verifyOtp = 'verifyOtp';
  static const String personalDetails = 'personalDetails';
  static const String basicDetails = 'Basicdetails';
  static const String companyDetails = 'companydetails';
  static const String kycDocuments = 'kycDocuments';
  static const String loanDocuments = 'LoanDocuments';
  static const String refreshToken = 'refreshToken';
  static const String loanStatus = 'LoanStatus';
  static const String loanStatusHome = 'homeStatus';
  static const String getUserProfile = 'getUserProfile';

  static const String submitLoanApplication = 'submitLoanApplication';
  static const String reviewReasons = 'getReason';
  static const String submitReviewReason = 'reason';

  static bool isPublicAuthEndpoint(String path) {
    final normalizedPath = path.split('?').first;
    final segments = normalizedPath
        .split('/')
        .where((segment) => segment.isNotEmpty)
        .toList();
    if (segments.isEmpty) return false;
    final endpoint = segments.last;
    return endpoint == sendOtp || endpoint == verifyOtp;
  }
}
