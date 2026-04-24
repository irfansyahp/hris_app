import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/employee.dart';
import '../../providers/employee_provider.dart';
import '../../providers/department_provider.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/custom_text_field.dart';

class EmployeeFormScreen extends StatefulWidget {
  final Employee? employee;

  const EmployeeFormScreen({super.key, this.employee});

  @override
  State<EmployeeFormScreen> createState() => _EmployeeFormScreenState();
}

class _EmployeeFormScreenState extends State<EmployeeFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _employeeIdController;
  late TextEditingController _addressController;
  late TextEditingController _salaryController;
  late TextEditingController _emergencyContactController;
  late TextEditingController _emergencyPhoneController;
  String _selectedDepartment = 'Engineering';
  String _selectedPosition = 'Software Engineer';
  String _selectedGender = 'Laki-laki';
  String _selectedStatus = 'Active';
  DateTime _joinDate = DateTime.now();
  DateTime? _dateOfBirth;

  bool get isEditing => widget.employee != null;

  @override
  void initState() {
    super.initState();
    final emp = widget.employee;
    _nameController = TextEditingController(text: emp?.name ?? '');
    _emailController = TextEditingController(text: emp?.email ?? '');
    _phoneController = TextEditingController(text: emp?.phone ?? '');
    _employeeIdController = TextEditingController(text: emp?.employeeId ?? '');
    _addressController = TextEditingController(text: emp?.address ?? '');
    _salaryController = TextEditingController(
        text: emp != null ? emp.salary.toStringAsFixed(0) : '');
    _emergencyContactController =
        TextEditingController(text: emp?.emergencyContact ?? '');
    _emergencyPhoneController =
        TextEditingController(text: emp?.emergencyPhone ?? '');
    if (emp != null) {
      _selectedDepartment = emp.department;
      _selectedPosition = emp.position;
      _selectedGender = emp.gender;
      _selectedStatus = emp.status;
      _joinDate = emp.joinDate;
      _dateOfBirth = emp.dateOfBirth;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _employeeIdController.dispose();
    _addressController.dispose();
    _salaryController.dispose();
    _emergencyContactController.dispose();
    _emergencyPhoneController.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final employee = Employee(
        id: widget.employee?.id ?? '',
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        position: _selectedPosition,
        department: _selectedDepartment,
        employeeId: _employeeIdController.text.trim(),
        joinDate: _joinDate,
        salary: double.tryParse(_salaryController.text) ?? 0,
        status: _selectedStatus,
        address: _addressController.text.trim(),
        dateOfBirth: _dateOfBirth,
        gender: _selectedGender,
        emergencyContact: _emergencyContactController.text.trim(),
        emergencyPhone: _emergencyPhoneController.text.trim(),
      );

      final provider = context.read<EmployeeProvider>();
      if (isEditing) {
        provider.updateEmployee(employee);
      } else {
        provider.addEmployee(employee);
      }

      Helpers.showSnackBar(
        context,
        isEditing ? 'Data karyawan diperbarui' : 'Karyawan baru ditambahkan',
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final deptProvider = context.watch<DepartmentProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Karyawan' : 'Tambah Karyawan'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text(
              'Simpan',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Data Pribadi', style: AppTextStyles.heading3),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _nameController,
                labelText: 'Nama Lengkap',
                prefixIcon: Icons.person,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Nama wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _emailController,
                labelText: 'Email',
                prefixIcon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Email wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _phoneController,
                labelText: 'No. Telepon',
                prefixIcon: Icons.phone,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _selectedGender,
                decoration: InputDecoration(
                  labelText: 'Jenis Kelamin',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
                items: ['Laki-laki', 'Perempuan']
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (v) => setState(() => _selectedGender = v!),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _addressController,
                labelText: 'Alamat',
                prefixIcon: Icons.location_on,
                maxLines: 2,
              ),
              const SizedBox(height: 24),
              const Text('Data Pekerjaan', style: AppTextStyles.heading3),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _employeeIdController,
                labelText: 'ID Karyawan',
                prefixIcon: Icons.badge,
                validator: (v) =>
                    v == null || v.isEmpty ? 'ID Karyawan wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: deptProvider.departmentNames.contains(_selectedDepartment)
                    ? _selectedDepartment
                    : deptProvider.departmentNames.firstOrNull,
                decoration: InputDecoration(
                  labelText: 'Departemen',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
                items: deptProvider.departmentNames
                    .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                    .toList(),
                onChanged: (v) => setState(() => _selectedDepartment = v!),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: TextEditingController(text: _selectedPosition),
                labelText: 'Jabatan',
                prefixIcon: Icons.work,
                onChanged: (v) => _selectedPosition = v,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _salaryController,
                labelText: 'Gaji Pokok',
                prefixIcon: Icons.attach_money,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _selectedStatus,
                decoration: InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
                items: ['Active', 'Inactive']
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => setState(() => _selectedStatus = v!),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                readOnly: true,
                controller: TextEditingController(
                    text: Helpers.formatDate(_joinDate)),
                labelText: 'Tanggal Bergabung',
                prefixIcon: Icons.calendar_today,
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: _joinDate,
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now(),
                  );
                  if (date != null) setState(() => _joinDate = date);
                },
              ),
              const SizedBox(height: 24),
              const Text('Kontak Darurat', style: AppTextStyles.heading3),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _emergencyContactController,
                labelText: 'Nama Kontak Darurat',
                prefixIcon: Icons.contact_phone,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _emergencyPhoneController,
                labelText: 'No. Telepon Darurat',
                prefixIcon: Icons.phone,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    isEditing ? 'Perbarui' : 'Simpan',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
