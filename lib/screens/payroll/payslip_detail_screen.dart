import 'package:flutter/material.dart';
import '../../models/payroll.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/custom_card.dart';

class PayslipDetailScreen extends StatelessWidget {
  final Payroll payroll;

  const PayslipDetailScreen({super.key, required this.payroll});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Slip Gaji'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 16),
            _buildEarnings(),
            const SizedBox(height: 16),
            _buildDeductions(),
            const SizedBox(height: 16),
            _buildTotal(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return CustomCard(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          const Text(
            'SLIP GAJI',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
              letterSpacing: 2,
            ),
          ),
          const Divider(),
          _PayslipRow(label: 'Nama', value: payroll.employeeName),
          _PayslipRow(label: 'Periode', value: payroll.period),
          _PayslipRow(
            label: 'Tanggal Bayar',
            value: Helpers.formatDate(payroll.payDate),
          ),
          _PayslipRow(label: 'Status', value: payroll.status),
        ],
      ),
    );
  }

  Widget _buildEarnings() {
    return CustomCard(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'PENDAPATAN',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.success,
              letterSpacing: 1,
            ),
          ),
          const Divider(),
          _PayslipRow(
            label: 'Gaji Pokok',
            value: Helpers.formatCurrency(payroll.basicSalary),
          ),
          _PayslipRow(
            label: 'Tunjangan Transport',
            value: Helpers.formatCurrency(payroll.transportAllowance),
          ),
          _PayslipRow(
            label: 'Tunjangan Makan',
            value: Helpers.formatCurrency(payroll.mealAllowance),
          ),
          _PayslipRow(
            label: 'Tunjangan Kesehatan',
            value: Helpers.formatCurrency(payroll.healthAllowance),
          ),
          if (payroll.overtime > 0)
            _PayslipRow(
              label: 'Lembur',
              value: Helpers.formatCurrency(payroll.overtime),
            ),
          if (payroll.bonus > 0)
            _PayslipRow(
              label: 'Bonus',
              value: Helpers.formatCurrency(payroll.bonus),
            ),
          const Divider(),
          _PayslipRow(
            label: 'Total Pendapatan',
            value: Helpers.formatCurrency(payroll.totalEarnings),
            isBold: true,
          ),
        ],
      ),
    );
  }

  Widget _buildDeductions() {
    return CustomCard(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'POTONGAN',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.error,
              letterSpacing: 1,
            ),
          ),
          const Divider(),
          _PayslipRow(
            label: 'PPh 21',
            value: Helpers.formatCurrency(payroll.taxDeduction),
          ),
          _PayslipRow(
            label: 'BPJS',
            value: Helpers.formatCurrency(payroll.bpjsDeduction),
          ),
          if (payroll.otherDeductions > 0)
            _PayslipRow(
              label: 'Potongan Lain',
              value: Helpers.formatCurrency(payroll.otherDeductions),
            ),
          const Divider(),
          _PayslipRow(
            label: 'Total Potongan',
            value: Helpers.formatCurrency(payroll.totalDeductions),
            isBold: true,
          ),
        ],
      ),
    );
  }

  Widget _buildTotal() {
    return CustomCard(
      margin: EdgeInsets.zero,
      color: AppColors.primary,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'GAJI BERSIH',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1,
            ),
          ),
          Text(
            Helpers.formatCurrency(payroll.netSalary),
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _PayslipRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _PayslipRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isBold
                ? AppTextStyles.body1.copyWith(fontWeight: FontWeight.bold)
                : AppTextStyles.body2,
          ),
          Text(
            value,
            style: isBold
                ? AppTextStyles.body1.copyWith(fontWeight: FontWeight.bold)
                : AppTextStyles.body1,
          ),
        ],
      ),
    );
  }
}
