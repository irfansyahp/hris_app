import 'package:flutter/material.dart';
import '../../models/leave_request.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/status_badge.dart';

class LeaveDetailScreen extends StatelessWidget {
  final LeaveRequest request;

  const LeaveDetailScreen({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Cuti'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomCard(
              margin: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: AppColors.primaryLight,
                        child: Text(
                          Helpers.getInitials(request.employeeName),
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              request.employeeName,
                              style: AppTextStyles.heading3,
                            ),
                            Text(request.leaveType,
                                style: AppTextStyles.body2),
                          ],
                        ),
                      ),
                      StatusBadge(status: request.status, fontSize: 14),
                    ],
                  ),
                  const Divider(height: 24),
                  _DetailRow(
                    icon: Icons.calendar_today,
                    label: 'Tanggal Mulai',
                    value: Helpers.formatDate(request.startDate),
                  ),
                  _DetailRow(
                    icon: Icons.calendar_today,
                    label: 'Tanggal Selesai',
                    value: Helpers.formatDate(request.endDate),
                  ),
                  _DetailRow(
                    icon: Icons.timer,
                    label: 'Total Hari',
                    value: '${request.totalDays} hari',
                  ),
                  _DetailRow(
                    icon: Icons.note,
                    label: 'Alasan',
                    value: request.reason,
                  ),
                  _DetailRow(
                    icon: Icons.send,
                    label: 'Tanggal Pengajuan',
                    value: Helpers.formatDate(request.requestDate),
                  ),
                  if (request.approvedBy != null)
                    _DetailRow(
                      icon: Icons.check_circle,
                      label: 'Disetujui oleh',
                      value: request.approvedBy!,
                    ),
                  if (request.approvedDate != null)
                    _DetailRow(
                      icon: Icons.date_range,
                      label: 'Tanggal Persetujuan',
                      value: Helpers.formatDate(request.approvedDate!),
                    ),
                  if (request.rejectionReason != null &&
                      request.rejectionReason!.isNotEmpty)
                    _DetailRow(
                      icon: Icons.cancel,
                      label: 'Alasan Penolakan',
                      value: request.rejectionReason!,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.textSecondary),
          const SizedBox(width: 8),
          SizedBox(
            width: 130,
            child: Text(label, style: AppTextStyles.body2),
          ),
          Expanded(child: Text(value, style: AppTextStyles.body1)),
        ],
      ),
    );
  }
}
