import 'package:flutter/material.dart';
import '../models/employee.dart';
import '../services/dummy_data.dart';
import 'package:uuid/uuid.dart';

class EmployeeProvider extends ChangeNotifier {
  List<Employee> _employees = [];
  bool _isLoading = false;
  String _searchQuery = '';
  String _filterDepartment = 'Semua';

  List<Employee> get employees {
    var filtered = _employees;
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where((e) =>
              e.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              e.employeeId.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              e.email.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }
    if (_filterDepartment != 'Semua') {
      filtered = filtered.where((e) => e.department == _filterDepartment).toList();
    }
    return filtered;
  }

  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  String get filterDepartment => _filterDepartment;
  int get totalEmployees => _employees.length;
  int get activeEmployees => _employees.where((e) => e.status == 'Active').length;

  void loadEmployees() {
    _isLoading = true;
    notifyListeners();
    _employees = DummyData.getEmployees();
    _isLoading = false;
    notifyListeners();
  }

  void addEmployee(Employee employee) {
    final newEmployee = employee.copyWith(id: const Uuid().v4());
    _employees.add(newEmployee);
    notifyListeners();
  }

  void updateEmployee(Employee employee) {
    final index = _employees.indexWhere((e) => e.id == employee.id);
    if (index != -1) {
      _employees[index] = employee;
      notifyListeners();
    }
  }

  void deleteEmployee(String id) {
    _employees.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setFilterDepartment(String department) {
    _filterDepartment = department;
    notifyListeners();
  }

  Employee? getEmployeeById(String id) {
    try {
      return _employees.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }
}
