import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/recruitment_provider.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/empty_state.dart';

class CandidateListScreen extends StatefulWidget {
  const CandidateListScreen({super.key});

  @override
  State<CandidateListScreen> createState() => _CandidateListScreenState();
}

class _CandidateListScreenState extends State<CandidateListScreen> {
  String _filterStatus = 'Semua';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Semua Kandidat'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Consumer<RecruitmentProvider>(
        builder: (context, provider, _) {
          var candidates = provider.candidates;
          if (_filterStatus != 'Semua') {
            candidates = candidates
                .where((c) => c.status == _filterStatus)
                .toList();
          }
          if (_searchQuery.isNotEmpty) {
            candidates = candidates
                .where((c) =>
                    c.name
                        .toLowerCase()
                        .contains(_searchQuery.toLowerCase()) ||
                    c.email
                        .toLowerCase()
                        .contains(_searchQuery.toLowerCase()) ||
                    c.jobTitle
                        .toLowerCase()
                        .contains(_searchQuery.toLowerCase()))
                .toList();
          }

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      onChanged: (v) => setState(() => _searchQuery = v),
                      decoration: InputDecoration(
                        hintText: 'Cari kandidat...',
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.grey[50],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 40,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _buildFilterChip('Semua'),
                          ...RecruitmentProvider.candidateStatuses
                              .map((s) => _buildFilterChip(s)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: candidates.isEmpty
                    ? const EmptyState(
                        icon: Icons.people_outline,
                        title: 'Tidak ada kandidat ditemukan',
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 16),
                        itemCount: candidates.length,
                        itemBuilder: (context, index) {
                          final candidate = candidates[index];
                          return CustomCard(
                            onTap: () => _showDetail(
                                context, candidate, provider),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        candidate.name,
                                        style: AppTextStyles.body1.copyWith(
                                            fontWeight: FontWeight.w600),
                                      ),
                                      Text(candidate.jobTitle,
                                          style: AppTextStyles.body2),
                                      Row(
                                        children: [
                                          if (candidate.source != null) ...[
                                            Icon(Icons.source,
                                                size: 12,
                                                color: Colors.grey[400]),
                                            const SizedBox(width: 4),
                                            Text(candidate.source!,
                                                style: AppTextStyles.caption),
                                            const SizedBox(width: 8),
                                          ],
                                          Text(
                                            Helpers.formatDate(
                                                candidate.appliedDate),
                                            style: AppTextStyles.caption,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                StatusBadge(status: candidate.status),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFilterChip(String status) {
    final isSelected = _filterStatus == status;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(status == 'Semua' ? 'Semua' : status),
        selected: isSelected,
        onSelected: (_) => setState(() => _filterStatus = status),
        selectedColor: AppColors.primaryLight,
        checkmarkColor: AppColors.primary,
        labelStyle: TextStyle(
          color: isSelected ? AppColors.primary : AppColors.textSecondary,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          fontSize: 12,
        ),
      ),
    );
  }

  void _showDetail(BuildContext context, dynamic candidate,
      RecruitmentProvider provider) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.7,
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
                  StatusBadge(status: candidate.status),
                ],
              ),
              const Divider(height: 24),
              _InfoRow(Icons.email, 'Email', candidate.email),
              _InfoRow(Icons.phone, 'Telepon', candidate.phone),
              if (candidate.education != null)
                _InfoRow(Icons.school, 'Pendidikan', candidate.education!),
              if (candidate.experience != null)
                _InfoRow(
                    Icons.work_history, 'Pengalaman', candidate.experience!),
              if (candidate.expectedSalary != null)
                _InfoRow(Icons.attach_money, 'Gaji Diharapkan',
                    Helpers.formatCurrency(candidate.expectedSalary!)),
              if (candidate.source != null)
                _InfoRow(Icons.source, 'Sumber', candidate.source!),
              _InfoRow(Icons.calendar_today, 'Tanggal Melamar',
                  Helpers.formatDate(candidate.appliedDate)),
              if (candidate.notes != null &&
                  candidate.notes!.isNotEmpty) ...[
                const SizedBox(height: 12),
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
                children:
                    RecruitmentProvider.candidateStatuses.map((status) {
                  final isCurrent = candidate.status == status;
                  return ChoiceChip(
                    label: Text(status),
                    selected: isCurrent,
                    selectedColor: Helpers.getStatusColor(status),
                    labelStyle: TextStyle(
                      color: isCurrent ? Colors.white : null,
                      fontWeight:
                          isCurrent ? FontWeight.bold : FontWeight.normal,
                    ),
                    onSelected: isCurrent
                        ? null
                        : (_) {
                            provider.updateCandidateStatus(
                                candidate.id, status);
                            Navigator.pop(ctx);
                            Helpers.showSnackBar(
                              context,
                              'Status ${candidate.name} diubah ke $status',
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
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.textSecondary),
          const SizedBox(width: 8),
          SizedBox(width: 120, child: Text(label, style: AppTextStyles.body2)),
          Expanded(child: Text(value, style: AppTextStyles.body1)),
        ],
      ),
    );
  }
}
