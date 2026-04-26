import 'package:flutter/material.dart';
import '../models/department.dart';
import '../services/dummy_data.dart';
import 'package:uuid/uuid.dart';

class DepartmentProvider extends ChangeNotifier {
  List<Department> _departments = [];
  List<Position> _positions = [];
  bool _isLoading = false;

  List<Department> get departments => _departments;
  List<Position> get positions => _positions;
  bool get isLoading => _isLoading;

  void loadDepartments() {
    _isLoading = true;
    notifyListeners();
    _departments = DummyData.getDepartments();
    _positions = DummyData.getPositions();
    _isLoading = false;
    notifyListeners();
  }

  void addDepartment(Department department) {
    final newDepartment = department.copyWith(id: const Uuid().v4());
    _departments.add(newDepartment);
    notifyListeners();
  }

  void updateDepartment(Department department) {
    final index = _departments.indexWhere((d) => d.id == department.id);
    if (index != -1) {
      _departments[index] = department;
      notifyListeners();
    }
  }

  void deleteDepartment(String id) {
    _departments.removeWhere((d) => d.id == id);
    notifyListeners();
  }

  List<Position> getPositionsByDepartment(String departmentId) {
    return _positions.where((p) => p.departmentId == departmentId).toList();
  }

  List<String> get departmentNames =>
      _departments.map((d) => d.name).toList();
}
