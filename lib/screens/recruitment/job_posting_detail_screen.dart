import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/recruitment.dart';
import '../../providers/recruitment_provider.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/status_badge.dart';
import 'candidate_form_screen.dart';

class JobPostingDetailScreen extends StatelessWidget {
  final JobPosting jobPosting;

  const JobPostingDetailScreen({super.key, required this.jobPosting});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Lowongan'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          if (jobPosting.status == 'Aktif')
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'close') {
                  context
                      .read<RecruitmentProvider>()
                      .closeJobPosting(jobPosting.id);
                  Helpers.showSnackBar(context, 'Lowongan ditutup');
                  Navigator.pop(context);
                }
              },
              itemBuilder: (_) => [
                const PopupMenuItem(
                  value: 'close',
                  child: Row(
                    children: [
                      Icon(Icons.close, color: AppColors.error),
                      SizedBox(width: 8),
                      Text('Tutup Lowongan'),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
      floatingActionButton: jobPosting.status == 'Aktif'
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        CandidateFormScreen(jobPosting: jobPosting),
                  ),
                );
              },
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.person_add),
              label: const Text('Tambah Kandidat'),
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildDetails(),
            _buildRequirements(),
            _buildCandidates(context),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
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
          Row(
            children: [
              Expanded(
                child: Text(
                  jobPosting.title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              StatusBadge(
                status:
                    jobPosting.status == 'Aktif' ? 'Active' : 'Inactive',
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            jobPosting.department,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              _HeaderInfo(
                icon: Icons.location_on,
                text: jobPosting.location,
              ),
              _HeaderInfo(
                icon: Icons.schedule,
                text: jobPosting.employmentType,
              ),
              _HeaderInfo(
                icon: Icons.trending_up,
                text: jobPosting.experienceLevel,
              ),
            ],
          ),
          if (jobPosting.salaryMin > 0) ...[
            const SizedBox(height: 8),
            _HeaderInfo(
              icon: Icons.attach_money,
              text:
                  '${Helpers.formatCurrency(jobPosting.salaryMin)} - ${Helpers.formatCurrency(jobPosting.salaryMax)}',
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDetails() {
    return CustomCard(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Deskripsi', style: AppTextStyles.heading3),
          const SizedBox(height: 8),
          Text(jobPosting.description, style: AppTextStyles.body1),
          const Divider(height: 24),
          Row(
            children: [
              Expanded(
                child: _InfoChip(
                  icon: Icons.people,
                  label: '${jobPosting.applicantCount} Pelamar',
                ),
              ),
              Expanded(
                child: _InfoChip(
                  icon: Icons.calendar_today,
                  label: Helpers.formatDate(jobPosting.postedDate),
                ),
              ),
            ],
          ),
          if (jobPosting.closingDate != null) ...[
            const SizedBox(height: 8),
            _InfoChip(
              icon: Icons.event_busy,
              label:
                  'Ditutup: ${Helpers.formatDate(jobPosting.closingDate!)}',
            ),
          ],
          const SizedBox(height: 8),
          Text(
            'Diposting oleh: ${jobPosting.postedBy}',
            style: AppTextStyles.caption,
          ),
        ],
      ),
    );
  }

  Widget _buildRequirements() {
    if (jobPosting.requirements.isEmpty) return const SizedBox.shrink();

    return CustomCard(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Persyaratan', style: AppTextStyles.heading3),
          const SizedBox(height: 8),
          ...jobPosting.requirements.map(
            (req) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle,
                      size: 18, color: AppColors.success),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(req, style: AppTextStyles.body1),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCandidates(BuildContext context) {
    return Consumer<RecruitmentProvider>(
      builder: (context, provider, _) {
        final candidates = provider.getCandidatesByJob(jobPosting.id);
        if (candidates.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(
              child: Text(
                'Belum ada kandidat untuk lowongan ini',
                style: AppTextStyles.body2,
              ),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Kandidat (${candidates.length})',
                style: AppTextStyles.heading3,
              ),
              const SizedBox(height: 8),
              ...candidates.map(
                (candidate) => CustomCard(
                  margin: const EdgeInsets.only(bottom: 8),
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
                              style: AppTextStyles.body1
                                  .copyWith(fontWeight: FontWeight.w600),
                            ),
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
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HeaderInfo extends StatelessWidget {
  final IconData icon;
  final String text;

  const _HeaderInfo({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: Colors.white70),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.9),
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Text(label, style: AppTextStyles.body2),
      ],
    );
  }
}
