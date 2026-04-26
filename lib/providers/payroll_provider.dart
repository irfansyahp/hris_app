import 'package:flutter/material.dart';
import '../models/payroll.dart';
import '../services/dummy_data.dart';

class PayrollProvider extends ChangeNotifier {
  List<Payroll> _payrolls = [];
  bool _isLoading = false;

  List<Payroll> get payrolls => _payrolls;
  bool get isLoading => _isLoading;

  void loadPayrolls() {
    _isLoading = true;
    notifyListeners();
    _payrolls = DummyData.getPayrolls();
    _isLoading = false;
    notifyListeners();
  }

  List<Payroll> getPayrollsByEmployee(String employeeId) {
    return _payrolls.where((p) => p.employeeId == employeeId).toList();
  }

  List<Payroll> getPayrollsByPeriod(String period) {
    return _payrolls.where((p) => p.period == period).toList();
  }

  Payroll? getLatestPayroll(String employeeId) {
    final empPayrolls = getPayrollsByEmployee(employeeId);
    if (empPayrolls.isEmpty) return null;
    empPayrolls.sort((a, b) => b.payDate.compareTo(a.payDate));
    return empPayrolls.first;
  }
}
