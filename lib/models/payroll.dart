class Payroll {
  final String id;
  final String employeeId;
  final String employeeName;
  final String period;
  final double basicSalary;
  final double transportAllowance;
  final double mealAllowance;
  final double healthAllowance;
  final double overtime;
  final double bonus;
  final double taxDeduction;
  final double bpjsDeduction;
  final double otherDeductions;
  final DateTime payDate;
  final String status;

  Payroll({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.period,
    required this.basicSalary,
    this.transportAllowance = 0,
    this.mealAllowance = 0,
    this.healthAllowance = 0,
    this.overtime = 0,
    this.bonus = 0,
    this.taxDeduction = 0,
    this.bpjsDeduction = 0,
    this.otherDeductions = 0,
    required this.payDate,
    this.status = 'Dibayar',
  });

  double get totalEarnings =>
      basicSalary +
      transportAllowance +
      mealAllowance +
      healthAllowance +
      overtime +
      bonus;

  double get totalDeductions =>
      taxDeduction + bpjsDeduction + otherDeductions;

  double get netSalary => totalEarnings - totalDeductions;
}
