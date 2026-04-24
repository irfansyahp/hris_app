import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../providers/employee_provider.dart';
import '../../providers/attendance_provider.dart';
import '../../providers/leave_provider.dart';
import '../../providers/auth_provider.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/custom_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final employeeProvider = context.watch<EmployeeProvider>();
    final attendanceProvider = context.watch<AttendanceProvider>();
    final leaveProvider = context.watch<LeaveProvider>();

    return RefreshIndicator(
      onRefresh: () async {
        employeeProvider.loadEmployees();
        attendanceProvider.loadRecords();
        leaveProvider.loadRequests();
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGreetingHeader(authProvider),
            _buildQuickActions(context, attendanceProvider),
            _buildStatCards(employeeProvider, attendanceProvider, leaveProvider),
            _buildAttendanceChart(attendanceProvider),
            _buildRecentLeaveRequests(leaveProvider),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildGreetingHeader(AuthProvider authProvider) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Helpers.getGreeting(),
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            authProvider.currentUser?.name ?? 'User',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${authProvider.currentUser?.position ?? ''} - ${authProvider.currentUser?.department ?? ''}',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(
      BuildContext context, AttendanceProvider attendanceProvider) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Aksi Cepat', style: AppTextStyles.heading3),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _QuickActionButton(
                  icon: Icons.login,
                  label: 'Clock In',
                  color: AppColors.success,
                  isActive: !attendanceProvider.isClockedIn,
                  onTap: () {
                    if (!attendanceProvider.isClockedIn) {
                      attendanceProvider.clockIn('emp-2', 'Admin HRIS');
                      Helpers.showSnackBar(context,
                          'Clock In berhasil pada ${Helpers.formatTime(DateTime.now())}');
                    }
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _QuickActionButton(
                  icon: Icons.logout,
                  label: 'Clock Out',
                  color: AppColors.error,
                  isActive: attendanceProvider.isClockedIn,
                  onTap: () {
                    if (attendanceProvider.isClockedIn) {
                      attendanceProvider.clockOut('emp-2');
                      Helpers.showSnackBar(context,
                          'Clock Out berhasil pada ${Helpers.formatTime(DateTime.now())}');
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCards(
    EmployeeProvider employeeProvider,
    AttendanceProvider attendanceProvider,
    LeaveProvider leaveProvider,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        childAspectRatio: 1.4,
        children: [
          StatCard(
            title: 'Total Karyawan',
            value: '${employeeProvider.totalEmployees}',
            icon: Icons.people,
            color: AppColors.primary,
            subtitle: '${employeeProvider.activeEmployees} aktif',
          ),
          StatCard(
            title: 'Hadir Hari Ini',
            value: '${attendanceProvider.todayPresent}',
            icon: Icons.check_circle,
            color: AppColors.success,
            subtitle: '${attendanceProvider.todayLate} terlambat',
          ),
          StatCard(
            title: 'Cuti Hari Ini',
            value: '${attendanceProvider.todayLeave}',
            icon: Icons.event_busy,
            color: AppColors.warning,
            subtitle: '${leaveProvider.pendingRequests.length} menunggu',
          ),
          StatCard(
            title: 'Tidak Hadir',
            value: '${attendanceProvider.todayAbsent}',
            icon: Icons.cancel,
            color: AppColors.error,
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceChart(AttendanceProvider attendanceProvider) {
    return CustomCard(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Statistik Kehadiran Hari Ini', style: AppTextStyles.heading3),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: PieChart(
              PieChartData(
                sections: [
                  PieChartSectionData(
                    value: attendanceProvider.todayPresent.toDouble().clamp(1, double.infinity),
                    title: 'Hadir\n${attendanceProvider.todayPresent}',
                    color: AppColors.success,
                    radius: 60,
                    titleStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  PieChartSectionData(
                    value: attendanceProvider.todayLate.toDouble().clamp(1, double.infinity),
                    title: 'Telat\n${attendanceProvider.todayLate}',
                    color: AppColors.warning,
                    radius: 60,
                    titleStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  PieChartSectionData(
                    value: attendanceProvider.todayLeave.toDouble().clamp(1, double.infinity),
                    title: 'Cuti\n${attendanceProvider.todayLeave}',
                    color: AppColors.primary,
                    radius: 60,
                    titleStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  PieChartSectionData(
                    value: attendanceProvider.todayAbsent.toDouble().clamp(1, double.infinity),
                    title: 'Absen\n${attendanceProvider.todayAbsent}',
                    color: AppColors.error,
                    radius: 60,
                    titleStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
                sectionsSpace: 2,
                centerSpaceRadius: 30,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentLeaveRequests(LeaveProvider leaveProvider) {
    final pendingRequests = leaveProvider.pendingRequests;
    if (pendingRequests.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Pengajuan Cuti Terbaru', style: AppTextStyles.heading3),
          const SizedBox(height: 12),
          ...pendingRequests.take(3).map((request) => CustomCard(
                margin: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.primaryLight,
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
                          Text(
                            '${request.leaveType} - ${request.totalDays} hari',
                            style: AppTextStyles.body2,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.warning.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Menunggu',
                        style: TextStyle(
                          color: AppColors.warning,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isActive;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isActive ? color : Colors.grey[300],
      borderRadius: BorderRadius.circular(16),
      elevation: isActive ? 4 : 0,
      shadowColor: color.withValues(alpha: 0.3),
      child: InkWell(
        onTap: isActive ? onTap : null,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 24),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
