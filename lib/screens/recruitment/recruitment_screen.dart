import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/recruitment_provider.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/empty_state.dart';
import 'job_posting_detail_screen.dart';
import 'job_posting_form_screen.dart';
import 'candidate_list_screen.dart';

class RecruitmentScreen extends StatefulWidget {
  const RecruitmentScreen({super.key});

  @override
  State<RecruitmentScreen> createState() => _RecruitmentScreenState();
}

class _RecruitmentScreenState extends State<RecruitmentScreen>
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rekrutmen'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_search),
            tooltip: 'Semua Kandidat',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CandidateListScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Buat Lowongan',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const JobPostingFormScreen(),
                ),
              );
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Overview'),
            Tab(text: 'Lowongan'),
            Tab(text: 'Kandidat'),
          ],
        ),
      ),
      body: Consumer<RecruitmentProvider>(
        builder: (context, provider, _) {
          return TabBarView(
            controller: _tabController,
            children: [
              _buildOverviewTab(provider),
              _buildJobPostingsTab(provider),
              _buildCandidatesTab(provider),
            ],
          );
        },
      ),
    );
  }

  Widget _buildOverviewTab(RecruitmentProvider provider) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.4,
              children: [
                StatCard(
                  title: 'Lowongan Aktif',
                  value: '${provider.totalOpenPositions}',
                  icon: Icons.work_outline,
                  color: AppColors.primary,
                ),
                StatCard(
                  title: 'Total Kandidat',
                  value: '${provider.totalCandidates}',
                  icon: Icons.people_outline,
                  color: AppColors.accent,
                ),
                StatCard(
                  title: 'Pelamar Baru',
                  value: '${provider.newApplicants}',
                  icon: Icons.person_add_alt,
                  color: AppColors.warning,
                ),
                StatCard(
                  title: 'Dalam Proses',
                  value: '${provider.inProcess}',
                  icon: Icons.hourglass_bottom,
                  color: AppColors.success,
                ),
              ],
            ),
          ),
          _buildRecruitmentPipeline(provider),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text('Lowongan Terbaru', style: AppTextStyles.heading3),
          ),
          ...provider.activePostings.take(3).map(
                (job) => _buildJobCard(job),
              ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildRecruitmentPipeline(RecruitmentProvider provider) {
    final pipeline = <String, int>{};
    for (final status in RecruitmentProvider.candidateStatuses) {
      pipeline[status] = provider.getCandidatesByStatus(status).length;
    }

    return CustomCard(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Pipeline Rekrutmen', style: AppTextStyles.heading3),
          const SizedBox(height: 16),
          ...pipeline.entries.map((entry) {
            final total =
                provider.totalCandidates > 0 ? provider.totalCandidates : 1;
            final percentage = entry.value / total;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _getStatusLabel(entry.key),
                        style: AppTextStyles.body2,
                      ),
                      Text(
                        '${entry.value}',
                        style: AppTextStyles.body1
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: percentage,
                      minHeight: 8,
                      backgroundColor: Colors.grey[200],
                      valueColor: AlwaysStoppedAnimation<Color>(
                        _getStatusPipelineColor(entry.key),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildJobPostingsTab(RecruitmentProvider provider) {
    if (provider.jobPostings.isEmpty) {
      return const EmptyState(
        icon: Icons.work_off,
        title: 'Belum ada lowongan',
        subtitle: 'Buat lowongan baru dengan menekan tombol +',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: provider.jobPostings.length,
      itemBuilder: (context, index) {
        return _buildJobCard(provider.jobPostings[index]);
      },
    );
  }

  Widget _buildCandidatesTab(RecruitmentProvider provider) {
    if (provider.candidates.isEmpty) {
      return const EmptyState(
        icon: Icons.people_outline,
        title: 'Belum ada kandidat',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: provider.candidates.length,
      itemBuilder: (context, index) {
        final candidate = provider.candidates[index];
        return _buildCandidateCard(candidate, provider);
      },
    );
  }

  Widget _buildJobCard(dynamic job) {
    return CustomCard(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => JobPostingDetailScreen(jobPosting: job),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.work, color: AppColors.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job.title,
                      style: AppTextStyles.body1
                          .copyWith(fontWeight: FontWeight.w600),
                    ),
                    Text(job.department, style: AppTextStyles.body2),
                  ],
                ),
              ),
              StatusBadge(
                status: job.status == 'Aktif' ? 'Active' : 'Inactive',
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _IconLabel(
                icon: Icons.location_on,
                label: job.location,
              ),
              const SizedBox(width: 16),
              _IconLabel(
                icon: Icons.schedule,
                label: job.employmentType,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _IconLabel(
                icon: Icons.people,
                label: '${job.applicantCount} pelamar',
              ),
              const Spacer(),
              Text(
                Helpers.formatDate(job.postedDate),
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCandidateCard(dynamic candidate, RecruitmentProvider provider) {
    return CustomCard(
      onTap: () {
        _showCandidateDetail(context, candidate, provider);
      },
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primaryLight,
            child: Text(
              Helpers.getInitials(candidate.name),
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
                  candidate.name,
                  style:
                      AppTextStyles.body1.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(candidate.jobTitle, style: AppTextStyles.body2),
                Text(
                  Helpers.formatDate(candidate.appliedDate),
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
          StatusBadge(status: candidate.status),
        ],
      ),
    );
  }

  void _showCandidateDetail(
      BuildContext context, dynamic candidate, RecruitmentProvider provider) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.75,
        maxChildSize: 0.95,
        minChildSize: 0.3,
        expand: false,
        builder: (_, scrollController) => Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            controller: scrollController,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: AppColors.primaryLight,
                    child: Text(
                      Helpers.getInitials(candidate.name),
                      style: const TextStyle(
                        fontSize: 22,
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(candidate.name, style: AppTextStyles.heading3),
                        Text(candidate.jobTitle, style: AppTextStyles.body2),
                      ],
                    ),
                  ),
                  StatusBadge(status: candidate.status, fontSize: 13),
                ],
              ),
              const Divider(height: 24),
              _DetailItem(
                  icon: Icons.email, label: 'Email', value: candidate.email),
              _DetailItem(
                  icon: Icons.phone, label: 'Telepon', value: candidate.phone),
              if (candidate.education != null)
                _DetailItem(
                  icon: Icons.school,
                  label: 'Pendidikan',
                  value: candidate.education!,
                ),
              if (candidate.experience != null)
                _DetailItem(
                  icon: Icons.work_history,
                  label: 'Pengalaman',
                  value: candidate.experience!,
                ),
              if (candidate.expectedSalary != null)
                _DetailItem(
                  icon: Icons.attach_money,
                  label: 'Gaji yang Diharapkan',
                  value: Helpers.formatCurrency(candidate.expectedSalary!),
                ),
              if (candidate.source != null)
                _DetailItem(
                  icon: Icons.source,
                  label: 'Sumber',
                  value: candidate.source!,
                ),
              _DetailItem(
                icon: Icons.calendar_today,
                label: 'Tanggal Melamar',
                value: Helpers.formatDate(candidate.appliedDate),
              ),
              if (candidate.notes != null && candidate.notes!.isNotEmpty) ...[
                const SizedBox(height: 8),
                const Text('Catatan', style: AppTextStyles.heading3),
                const SizedBox(height: 4),
                Text(candidate.notes!, style: AppTextStyles.body2),
              ],
              const SizedBox(height: 16),
              const Text('Update Status', style: AppTextStyles.heading3),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: RecruitmentProvider.candidateStatuses.map((status) {
                  final isCurrentStatus = candidate.status == status;
                  return ChoiceChip(
                    label: Text(_getStatusLabel(status)),
                    selected: isCurrentStatus,
                    selectedColor: _getStatusPipelineColor(status),
                    labelStyle: TextStyle(
                      color: isCurrentStatus ? Colors.white : null,
                      fontWeight:
                          isCurrentStatus ? FontWeight.bold : FontWeight.normal,
                    ),
                    onSelected: isCurrentStatus
                        ? null
                        : (_) {
                            provider.updateCandidateStatus(
                                candidate.id, status);
                            Navigator.pop(ctx);
                            Helpers.showSnackBar(
                              context,
                              'Status ${candidate.name} diubah ke ${_getStatusLabel(status)}',
                            );
                          },
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getStatusLabel(String status) {
    switch (status) {
      case 'Applied':
        return 'Melamar';
      case 'Screening':
        return 'Screening';
      case 'Interview':
        return 'Interview';
      case 'Offered':
        return 'Ditawari';
      case 'Hired':
        return 'Diterima';
      case 'Rejected':
        return 'Ditolak';
      default:
        return status;
    }
  }

  Color _getStatusPipelineColor(String status) {
    switch (status) {
      case 'Applied':
        return Colors.blue;
      case 'Screening':
        return Colors.orange;
      case 'Interview':
        return Colors.purple;
      case 'Offered':
        return Colors.teal;
      case 'Hired':
        return Colors.green;
      case 'Rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}

class _IconLabel extends StatelessWidget {
  final IconData icon;
  final String label;

  const _IconLabel({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Text(label, style: AppTextStyles.caption),
      ],
    );
  }
}

class _DetailItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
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
