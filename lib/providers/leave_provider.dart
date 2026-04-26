import 'package:flutter/material.dart';
import '../models/leave_request.dart';
import '../services/dummy_data.dart';
import 'package:uuid/uuid.dart';

class LeaveProvider extends ChangeNotifier {
  List<LeaveRequest> _requests = [];
  LeaveBalance? _balance;
  bool _isLoading = false;

  List<LeaveRequest> get requests => _requests;
  LeaveBalance? get balance => _balance;
  bool get isLoading => _isLoading;

  List<LeaveRequest> get pendingRequests =>
      _requests.where((r) => r.status == 'Menunggu').toList();
  List<LeaveRequest> get approvedRequests =>
      _requests.where((r) => r.status == 'Disetujui').toList();
  List<LeaveRequest> get rejectedRequests =>
      _requests.where((r) => r.status == 'Ditolak').toList();

  void loadRequests() {
    _isLoading = true;
    notifyListeners();
    _requests = DummyData.getLeaveRequests();
    _balance = DummyData.getLeaveBalance('emp-2');
    _isLoading = false;
    notifyListeners();
  }

  void addRequest(LeaveRequest request) {
    final newRequest = request.copyWith(id: const Uuid().v4());
    _requests.insert(0, newRequest);
    notifyListeners();
  }

  void approveRequest(String id, String approvedBy) {
    final index = _requests.indexWhere((r) => r.id == id);
    if (index != -1) {
      _requests[index] = _requests[index].copyWith(
        status: 'Disetujui',
        approvedBy: approvedBy,
        approvedDate: DateTime.now(),
      );
      notifyListeners();
    }
  }

  void rejectRequest(String id, String reason) {
    final index = _requests.indexWhere((r) => r.id == id);
    if (index != -1) {
      _requests[index] = _requests[index].copyWith(
        status: 'Ditolak',
        rejectionReason: reason,
      );
      notifyListeners();
    }
  }

  List<LeaveRequest> getRequestsByEmployee(String employeeId) {
    return _requests.where((r) => r.employeeId == employeeId).toList();
  }
}
