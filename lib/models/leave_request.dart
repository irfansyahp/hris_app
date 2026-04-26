class LeaveRequest {
  final String id;
  final String employeeId;
  final String employeeName;
  final String leaveType;
  final DateTime startDate;
  final DateTime endDate;
  final String reason;
  final String status;
  final DateTime requestDate;
  final String? approvedBy;
  final DateTime? approvedDate;
  final String? rejectionReason;

  LeaveRequest({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.leaveType,
    required this.startDate,
    required this.endDate,
    required this.reason,
    this.status = 'Menunggu',
    required this.requestDate,
    this.approvedBy,
    this.approvedDate,
    this.rejectionReason,
  });

  int get totalDays {
    return endDate.difference(startDate).inDays + 1;
  }

  LeaveRequest copyWith({
    String? id,
    String? employeeId,
    String? employeeName,
    String? leaveType,
    DateTime? startDate,
    DateTime? endDate,
    String? reason,
    String? status,
    DateTime? requestDate,
    String? approvedBy,
    DateTime? approvedDate,
    String? rejectionReason,
  }) {
    return LeaveRequest(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      employeeName: employeeName ?? this.employeeName,
      leaveType: leaveType ?? this.leaveType,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      reason: reason ?? this.reason,
      status: status ?? this.status,
      requestDate: requestDate ?? this.requestDate,
      approvedBy: approvedBy ?? this.approvedBy,
      approvedDate: approvedDate ?? this.approvedDate,
      rejectionReason: rejectionReason ?? this.rejectionReason,
    );
  }
}

class LeaveBalance {
  final String employeeId;
  final int annualLeave;
  final int sickLeave;
  final int personalLeave;
  final int usedAnnual;
  final int usedSick;
  final int usedPersonal;

  LeaveBalance({
    required this.employeeId,
    this.annualLeave = 12,
    this.sickLeave = 12,
    this.personalLeave = 3,
    this.usedAnnual = 0,
    this.usedSick = 0,
    this.usedPersonal = 0,
  });

  int get remainingAnnual => annualLeave - usedAnnual;
  int get remainingSick => sickLeave - usedSick;
  int get remainingPersonal => personalLeave - usedPersonal;
  int get totalRemaining => remainingAnnual + remainingSick + remainingPersonal;
  int get totalUsed => usedAnnual + usedSick + usedPersonal;
}
