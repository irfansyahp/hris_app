class User {
  final String id;
  final String name;
  final String email;
  final String role;
  final String? employeeId;
  final String? avatarUrl;
  final String? phone;
  final String? department;
  final String? position;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.role = 'employee',
    this.employeeId,
    this.avatarUrl,
    this.phone,
    this.department,
    this.position,
  });

  bool get isAdmin => role == 'admin' || role == 'hr';
  bool get isHR => role == 'hr';
  bool get isManager => role == 'manager';
}
