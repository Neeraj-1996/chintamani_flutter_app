import 'package:flutter/foundation.dart';

import '../repositories/loan_repository.dart';
import '../screens/home/home_dashboard_data.dart';

class LoanApplicationProvider extends ChangeNotifier {
  LoanApplicationProvider({LoanRepository? repository})
    : _repository = repository ?? LoanRepository();

  final LoanRepository _repository;

  // Calculator State
  bool _isLapLoan = false;
  double _selectedAmount = 50000;
  int? _selectedTenureMonths;
  bool _isSubmitting = false;

  // Submitted & Home Dashboard State
  String _applicationReferenceId = 'CFL-2025-894102';
  HomeDashboardData? _dashboardData;
  bool _isLoadingDashboard = false;
  int _selectedNavIndex = 0;
  String? _errorMessage;

  // Getters
  bool get isLapLoan => _isLapLoan;
  double get selectedAmount => _selectedAmount;
  int? get selectedTenureMonths => _selectedTenureMonths;
  bool get isSubmitting => _isSubmitting;

  String get applicationReferenceId => _applicationReferenceId;
  HomeDashboardData get dashboardData =>
      _dashboardData ?? HomeDashboardData.mockFallback();
  bool get isLoadingDashboard => _isLoadingDashboard;
  int get selectedNavIndex => _selectedNavIndex;
  String? get errorMessage => _errorMessage;

  double get minAmount => 50000;
  double get maxAmount => _isLapLoan ? 1000000 : 500000;
  double get stepAmount => 25000;

  // Calculator Actions
  void toggleLoanType() {
    _isLapLoan = !_isLapLoan;
    if (_selectedAmount > maxAmount) {
      _selectedAmount = maxAmount;
    }
    notifyListeners();
  }

  void updateAmount(double newAmount) {
    final clamped = newAmount.clamp(minAmount, maxAmount);
    final snapped =
        ((clamped - minAmount) / stepAmount).round() * stepAmount + minAmount;
    _selectedAmount = snapped.clamp(minAmount, maxAmount);
    notifyListeners();
  }

  void selectTenure(int months) {
    _selectedTenureMonths = months;
    _errorMessage = null;
    notifyListeners();
  }

  /// Submits calculator choices and saves the Reference ID for the Thank You & Home screens
  Future<String?> submitApplication() async {
    if (_selectedTenureMonths == null) {
      _errorMessage = 'Please select a repayment tenure.';
      notifyListeners();
      return null;
    }

    _isSubmitting = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final refId = await _repository.submitLoanApplication(
        loanAmount: _selectedAmount,
        tenureMonths: _selectedTenureMonths!,
        isLapLoan: _isLapLoan,
      );
      _applicationReferenceId = refId;
      return refId;
    } catch (e) {
      _errorMessage = e.toString();
      return null;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  // Home Dashboard Actions
  void setNavIndex(int index) {
    _selectedNavIndex = index;
    notifyListeners();
  }

  Future<void> loadDashboard() async {
    _isLoadingDashboard = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _dashboardData = await _repository.fetchDashboardData();
      _applicationReferenceId = _dashboardData!.referenceId;
    } catch (e) {
      _errorMessage = e.toString();
      _dashboardData ??= HomeDashboardData.mockFallback();
    } finally {
      _isLoadingDashboard = false;
      notifyListeners();
    }
  }
}
