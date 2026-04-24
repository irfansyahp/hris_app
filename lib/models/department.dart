class Department {
  final String id;
  final String name;
  final String? description;
  final String? headName;
  final int employeeCount;
  final String? location;

  Department({
    required this.id,
    required this.name,
    this.description,
    this.headName,
    this.employeeCount = 0,
    this.location,
  });

  Department copyWith({
    String? id,
    String? name,
    String? description,
    String? headName,
    int? employeeCount,
    String? location,
  }) {
    return Department(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      headName: headName ?? this.headName,
      employeeCount: employeeCount ?? this.employeeCount,
      location: location ?? this.location,
    );
  }
}

class Position {
  final String id;
  final String name;
  final String departmentId;
  final String? description;
  final String level;

  Position({
    required this.id,
    required this.name,
    required this.departmentId,
    this.description,
    this.level = 'Staff',
  });
}
