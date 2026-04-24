import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../providers/leave_provider.dart';
import '../../models/leave_request.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/empty_state.dart';
import 'leave_form_screen.dart';
import 'leave_detail_screen.dart';

class LeaveScreen extends StatefulWidget {
  const LeaveScreen({super.key});

  @override
  State<LeaveScreen> createState() => _LeaveScreenState();
}

class _LeaveScreenState extends State<LeaveScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LeaveProvider>(
      builder: (context, provider, _) {
        return Column(
          children: [
            _buildLeaveBalance(provider),
            Container(
              color: Colors.white,
              child: TabBar(
                controller: _tabController,
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.textSecondary,
                indicatorColor: AppColors.primary,
                tabs: [
                  Tab(text: 'Menunggu (${provider.pendingRequests.length})'),
                  Tab(text: 'Disetujui (${provider.approvedRequests.length})'),
                  Tab(text: 'Ditolak (${provider.rejectedRequests.length})'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildRequestList(provider.pendingRequests, provider),
                  _buildRequestList(provider.approvedRequests, provider),
                  _buildRequestList(provider.rejectedRequests, provider),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLeaveBalance(LeaveProvider provider) {
    final balance = provider.balance;
    if (balance == null) return const SizedBox.shrink();

    return CustomCard(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Sisa Cuti', style: AppTextStyles.heading3),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LeaveFormScreen()),
                  );
                },
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Ajukan'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _LeaveBalanceItem(
                label: 'Tahunan',
                remaining: balance.remainingAnnual,
                total: balance.annualLeave,
                color: AppColors.primary,
              ),
              _LeaveBalanceItem(
                label: 'Sakit',
                remaining: balance.remainingSick,
                total: balance.sickLeave,
                color: AppColors.warning,
              ),
              _LeaveBalanceItem(
                label: 'Pribadi',
                remaining: balance.remainingPersonal,
                total: balance.personalLeave,
                color: AppColors.accent,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRequestList(
      List<LeaveRequest> requests, LeaveProvider provider) {
    if (requests.isEmpty) {
      return const EmptyState(
        icon: Icons.event_note,
        title: 'Tidak ada data',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      itemCount: requests.length,
      itemBuilder: (context, index) {
        final request = requests[index];
        return CustomCard(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => LeaveDetailScreen(request: request),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.primaryLight,
                    radius: 20,
                    child: Text(
                      Helpers.getInitials(request.employeeName),
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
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
                          style: AppTextStyles.body1
                              .copyWith(fontWeight: FontWeight.w600),
                        ),
                        Text(request.leaveType, style: AppTextStyles.body2),
                      ],
                    ),
                  ),
                  StatusBadge(status: request.status),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.calendar_today,
                      size: 14, color: AppColors.textSecondary),
                  const SizedBox(width: 4),
                  Text(
                    '${Helpers.formatDate(request.startDate)} - ${Helpers.formatDate(request.endDate)}',
                    style: AppTextStyles.caption,
                  ),
                  const Spacer(),
                  Text(
                    '${request.totalDays} hari',
                    style: AppTextStyles.caption
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              if (request.status == 'Menunggu') ...[
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                      onPressed: () {
                        _showRejectDialog(context, request.id, provider);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.error,
                        side: const BorderSide(color: AppColors.error),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Tolak'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        provider.approveRequest(request.id, 'Admin HRIS');
                        Helpers.showSnackBar(context, 'Cuti disetujui');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.success,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Setujui'),
                    ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  void _showRejectDialog(
      BuildContext context, String requestId, LeaveProvider provider) {
    final reasonController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tolak Cuti'),
        content: TextField(
          controller: reasonController,
          decoration: const InputDecoration(
            labelText: 'Alasan penolakan',
            border: OutlineInputBorder(),
          ),
          maxLines: 3,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              provider.rejectRequest(
                  requestId, reasonController.text.trim());
              Navigator.pop(ctx);
              Helpers.showSnackBar(context, 'Cuti ditolak');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
            ),
            child: const Text('Tolak'),
          ),
        ],
      ),
    );
  }
}

class _LeaveBalanceItem extends StatelessWidget {
  final String label;
  final int remaining;
  final int total;
  final Color color;

  const _LeaveBalanceItem({
    required this.label,
    required this.remaining,
    required this.total,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: 40,
      lineWidth: 6,
      percent: total > 0 ? remaining / total : 0,
      center: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$remaining',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            '/$total',
            style: AppTextStyles.caption,
          ),
        ],
      ),
      progressColor: color,
      backgroundColor: color.withValues(alpha: 0.1),
      footer: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(label, style: AppTextStyles.caption),
      ),
    );
  }
}
