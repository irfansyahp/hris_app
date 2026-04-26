import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/attendance_provider.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/empty_state.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: AppColors.primary,
          child: TabBar(
            controller: _tabController,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: const [
              Tab(text: 'Hari Ini'),
              Tab(text: 'Riwayat'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildTodayTab(),
              _buildHistoryTab(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTodayTab() {
    return Consumer<AttendanceProvider>(
      builder: (context, provider, _) {
        final todayRecords = provider.getRecordsByDate(DateTime.now());

        return Column(
          children: [
            _buildClockCard(provider),
            _buildTodaySummary(provider),
            Expanded(
              child: todayRecords.isEmpty
                  ? const EmptyState(
                      icon: Icons.access_time,
                      title: 'Belum ada data kehadiran hari ini',
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: todayRecords.length,
                      itemBuilder: (context, index) {
                        final record = todayRecords[index];
                        return _buildAttendanceCard(record);
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildClockCard(AttendanceProvider provider) {
    return CustomCard(
      margin: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            Helpers.formatDate(DateTime.now()),
            style: AppTextStyles.body2,
          ),
          const SizedBox(height: 8),
          StreamBuilder(
            stream: Stream.periodic(const Duration(seconds: 1)),
            builder: (context, snapshot) {
              return Text(
                Helpers.formatTime(DateTime.now()),
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: provider.isClockedIn
                      ? null
                      : () {
                          provider.clockIn('emp-2', 'Admin HRIS');
                          Helpers.showSnackBar(context, 'Clock In berhasil!');
                        },
                  icon: const Icon(Icons.login),
                  label: const Text('Clock In'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.success,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: !provider.isClockedIn
                      ? null
                      : () {
                          provider.clockOut('emp-2');
                          Helpers.showSnackBar(context, 'Clock Out berhasil!');
                        },
                  icon: const Icon(Icons.logout),
                  label: const Text('Clock Out'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (provider.todayClockIn != null) ...[
            const SizedBox(height: 12),
            Text(
              'Clock In: ${Helpers.formatTime(provider.todayClockIn!)}',
              style: AppTextStyles.body2,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTodaySummary(AttendanceProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _SummaryChip(
            label: 'Hadir',
            count: provider.todayPresent,
            color: AppColors.success,
          ),
          _SummaryChip(
            label: 'Telat',
            count: provider.todayLate,
            color: AppColors.warning,
          ),
          _SummaryChip(
            label: 'Cuti',
            count: provider.todayLeave,
            color: AppColors.primary,
          ),
          _SummaryChip(
            label: 'Absen',
            count: provider.todayAbsent,
            color: AppColors.error,
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryTab() {
    return Consumer<AttendanceProvider>(
      builder: (context, provider, _) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.calendar_today,
                      color: AppColors.primary, size: 20),
                  const SizedBox(width: 8),
                  Text(Helpers.formatDate(_selectedDate),
                      style: AppTextStyles.body1),
                  const Spacer(),
                  TextButton(
                    onPressed: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: _selectedDate,
                        firstDate: DateTime(2020),
                        lastDate: DateTime.now(),
                      );
                      if (date != null) {
                        setState(() => _selectedDate = date);
                      }
                    },
                    child: const Text('Pilih Tanggal'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 16),
                itemCount: provider.records.length,
                itemBuilder: (context, index) {
                  return _buildAttendanceCard(provider.records[index]);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildAttendanceCard(dynamic record) {
    return CustomCard(
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primaryLight,
            child: Text(
              Helpers.getInitials(record.employeeName),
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
                  record.employeeName,
                  style:
                      AppTextStyles.body1.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    if (record.clockIn != null) ...[
                      const Icon(Icons.login, size: 14, color: AppColors.success),
                      const SizedBox(width: 4),
                      Text(
                        Helpers.formatTime(record.clockIn!),
                        style: AppTextStyles.caption,
                      ),
                      const SizedBox(width: 12),
                    ],
                    if (record.clockOut != null) ...[
                      const Icon(Icons.logout, size: 14, color: AppColors.error),
                      const SizedBox(width: 4),
                      Text(
                        Helpers.formatTime(record.clockOut!),
                        style: AppTextStyles.caption,
                      ),
                      const SizedBox(width: 12),
                    ],
                    if (record.workDuration != null)
                      Text(
                        record.workDurationFormatted,
                        style: AppTextStyles.caption
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                  ],
                ),
                if (record.notes != null)
                  Text(record.notes!, style: AppTextStyles.caption),
              ],
            ),
          ),
          StatusBadge(status: record.status),
        ],
      ),
    );
  }
}

class _SummaryChip extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const _SummaryChip({
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(
              '$count',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(fontSize: 11, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
