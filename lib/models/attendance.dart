class Attendance {
  final String id;
  final String employeeId;
  final String employeeName;
  final DateTime date;
  final DateTime? clockIn;
  final DateTime? clockOut;
  final String status;
  final String? notes;
  final String? location;

  Attendance({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.date,
    this.clockIn,
    this.clockOut,
    this.status = 'Hadir',
    this.notes,
    this.location,
  });

  Duration? get workDuration {
    if (clockIn != null && clockOut != null) {
      return clockOut!.difference(clockIn!);
    }
    return null;
  }

  String get workDurationFormatted {
    final duration = workDuration;
    if (duration == null) return '-';
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    return '${hours}j ${minutes}m';
  }

  Attendance copyWith({
    String? id,
    String? employeeId,
    String? employeeName,
    DateTime? date,
    DateTime? clockIn,
    DateTime? clockOut,
    String? status,
    String? notes,
    String? location,
  }) {
    return Attendance(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      employeeName: employeeName ?? this.employeeName,
      date: date ?? this.date,
      clockIn: clockIn ?? this.clockIn,
      clockOut: clockOut ?? this.clockOut,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      location: location ?? this.location,
    );
  }
}
