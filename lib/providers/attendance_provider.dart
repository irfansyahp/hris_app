import 'package:flutter/material.dart';
import '../models/attendance.dart';
import '../services/dummy_data.dart';
import 'package:uuid/uuid.dart';

class AttendanceProvider extends ChangeNotifier {
  List<Attendance> _records = [];
  bool _isLoading = false;
  bool _isClockedIn = false;
  DateTime? _todayClockIn;

  List<Attendance> get records => _records;
  bool get isLoading => _isLoading;
  bool get isClockedIn => _isClockedIn;
  DateTime? get todayClockIn => _todayClockIn;

  int get todayPresent => _records.where((r) =>
      _isSameDay(r.date, DateTime.now()) && r.status == 'Hadir').length;
  int get todayAbsent => _records.where((r) =>
      _isSameDay(r.date, DateTime.now()) && r.status == 'Tidak Hadir').length;
  int get todayLate => _records.where((r) =>
      _isSameDay(r.date, DateTime.now()) && r.status == 'Terlambat').length;
  int get todayLeave => _records.where((r) =>
      _isSameDay(r.date, DateTime.now()) && r.status == 'Cuti').length;

  void loadRecords() {
    _isLoading = true;
    notifyListeners();
    _records = DummyData.getAttendanceRecords();
    _isLoading = false;
    notifyListeners();
  }

  void clockIn(String employeeId, String employeeName) {
    final now = DateTime.now();
    final status = now.hour >= 9 ? 'Terlambat' : 'Hadir';
    final record = Attendance(
      id: const Uuid().v4(),
      employeeId: employeeId,
      employeeName: employeeName,
      date: now,
      clockIn: now,
      status: status,
      location: 'Mobile App',
    );
    _records.insert(0, record);
    _isClockedIn = true;
    _todayClockIn = now;
    notifyListeners();
  }

  void clockOut(String employeeId) {
    final now = DateTime.now();
    final index = _records.indexWhere((r) =>
        r.employeeId == employeeId &&
        _isSameDay(r.date, now) &&
        r.clockOut == null);
    if (index != -1) {
      _records[index] = _records[index].copyWith(clockOut: now);
      _isClockedIn = false;
      notifyListeners();
    }
  }

  List<Attendance> getRecordsByDate(DateTime date) {
    return _records.where((r) => _isSameDay(r.date, date)).toList();
  }

  List<Attendance> getRecordsByEmployee(String employeeId) {
    return _records.where((r) => r.employeeId == employeeId).toList();
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
