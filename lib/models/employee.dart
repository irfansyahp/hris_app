class Employee {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String position;
  final String department;
  final String employeeId;
  final DateTime joinDate;
  final double salary;
  final String status;
  final String? avatarUrl;
  final String address;
  final DateTime? dateOfBirth;
  final String gender;
  final String? emergencyContact;
  final String? emergencyPhone;

  Employee({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.position,
    required this.department,
    required this.employeeId,
    required this.joinDate,
    required this.salary,
    this.status = 'Active',
    this.avatarUrl,
    this.address = '',
    this.dateOfBirth,
    this.gender = 'Laki-laki',
    this.emergencyContact,
    this.emergencyPhone,
  });

  Employee copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? position,
    String? department,
    String? employeeId,
    DateTime? joinDate,
    double? salary,
    String? status,
    String? avatarUrl,
    String? address,
    DateTime? dateOfBirth,
    String? gender,
    String? emergencyContact,
    String? emergencyPhone,
  }) {
    return Employee(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      position: position ?? this.position,
      department: department ?? this.department,
      employeeId: employeeId ?? this.employeeId,
      joinDate: joinDate ?? this.joinDate,
      salary: salary ?? this.salary,
      status: status ?? this.status,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      address: address ?? this.address,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      emergencyPhone: emergencyPhone ?? this.emergencyPhone,
    );
  }
}
