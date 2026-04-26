import 'package:flutter/material.dart';
import '../../models/employee.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/status_badge.dart';
import 'employee_form_screen.dart';

class EmployeeDetailScreen extends StatelessWidget {
  final Employee employee;

  const EmployeeDetailScreen({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Karyawan'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EmployeeFormScreen(employee: employee),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            _buildPersonalInfo(),
            _buildEmploymentInfo(),
            _buildContactInfo(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 45,
            backgroundColor: Colors.white,
            child: Text(
              Helpers.getInitials(employee.name),
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            employee.name,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            employee.position,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            employee.department,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 8),
          StatusBadge(status: employee.status),
        ],
      ),
    );
  }

  Widget _buildPersonalInfo() {
    return CustomCard(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Informasi Pribadi', style: AppTextStyles.heading3),
          const Divider(),
          _InfoRow(label: 'Nama Lengkap', value: employee.name),
          _InfoRow(label: 'Email', value: employee.email),
          _InfoRow(label: 'Telepon', value: employee.phone),
          _InfoRow(label: 'Jenis Kelamin', value: employee.gender),
          _InfoRow(
            label: 'Tanggal Lahir',
            value: employee.dateOfBirth != null
                ? Helpers.formatDate(employee.dateOfBirth!)
                : '-',
          ),
          _InfoRow(label: 'Alamat', value: employee.address.isEmpty ? '-' : employee.address),
        ],
      ),
    );
  }

  Widget _buildEmploymentInfo() {
    return CustomCard(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Informasi Pekerjaan', style: AppTextStyles.heading3),
          const Divider(),
          _InfoRow(label: 'ID Karyawan', value: employee.employeeId),
          _InfoRow(label: 'Departemen', value: employee.department),
          _InfoRow(label: 'Jabatan', value: employee.position),
          _InfoRow(label: 'Tanggal Bergabung', value: Helpers.formatDate(employee.joinDate)),
          _InfoRow(label: 'Gaji Pokok', value: Helpers.formatCurrency(employee.salary)),
          _InfoRow(label: 'Status', value: employee.status),
        ],
      ),
    );
  }

  Widget _buildContactInfo() {
    return CustomCard(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Kontak Darurat', style: AppTextStyles.heading3),
          const Divider(),
          _InfoRow(
            label: 'Nama',
            value: employee.emergencyContact ?? '-',
          ),
          _InfoRow(
            label: 'Telepon',
            value: employee.emergencyPhone ?? '-',
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(label, style: AppTextStyles.body2),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.body1,
            ),
          ),
        ],
      ),
    );
  }
}
