import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/announcement_provider.dart';
import '../../models/announcement.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/custom_text_field.dart';

class AnnouncementScreen extends StatelessWidget {
  const AnnouncementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengumuman'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.mark_email_read),
            onPressed: () {
              context.read<AnnouncementProvider>().markAllAsRead();
              Helpers.showSnackBar(
                  context, 'Semua pengumuman ditandai sudah dibaca');
            },
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddForm(context),
          ),
        ],
      ),
      body: Consumer<AnnouncementProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.announcements.isEmpty) {
            return const EmptyState(
              icon: Icons.campaign,
              title: 'Belum ada pengumuman',
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: provider.announcements.length,
            itemBuilder: (context, index) {
              final ann = provider.announcements[index];
              return _buildAnnouncementCard(context, ann, provider);
            },
          );
        },
      ),
    );
  }

  Widget _buildAnnouncementCard(
      BuildContext context, Announcement ann, AnnouncementProvider provider) {
    final priorityColor =
        ann.priority == 'Tinggi' ? AppColors.error : AppColors.primary;

    return CustomCard(
      onTap: () {
        provider.markAsRead(ann.id);
        _showAnnouncementDetail(context, ann);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (!ann.isRead)
                Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.only(right: 8),
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              Expanded(
                child: Text(
                  ann.title,
                  style: AppTextStyles.body1.copyWith(
                    fontWeight: ann.isRead ? FontWeight.normal : FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: priorityColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  ann.priority,
                  style: TextStyle(
                    fontSize: 10,
                    color: priorityColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            ann.content,
            style: AppTextStyles.body2,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.person, size: 14, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Text(ann.author, style: AppTextStyles.caption),
              const Spacer(),
              const Icon(Icons.access_time, size: 14,
                  color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Text(
                Helpers.formatDate(ann.publishDate),
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showAnnouncementDetail(BuildContext context, Announcement ann) {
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
              if (ann.category != null)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    ann.category!,
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              Text(ann.title, style: AppTextStyles.heading2),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.person,
                      size: 16, color: AppColors.textSecondary),
                  const SizedBox(width: 4),
                  Text(ann.author, style: AppTextStyles.body2),
                  const SizedBox(width: 16),
                  const Icon(Icons.access_time,
                      size: 16, color: AppColors.textSecondary),
                  const SizedBox(width: 4),
                  Text(
                    Helpers.formatDateTime(ann.publishDate),
                    style: AppTextStyles.body2,
                  ),
                ],
              ),
              const Divider(height: 24),
              Text(ann.content, style: AppTextStyles.body1),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddForm(BuildContext context) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    String priority = 'Normal';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Buat Pengumuman'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomTextField(
                  controller: titleController,
                  labelText: 'Judul',
                  prefixIcon: Icons.title,
                ),
                const SizedBox(height: 12),
                CustomTextField(
                  controller: contentController,
                  labelText: 'Isi Pengumuman',
                  maxLines: 5,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: priority,
                  decoration: InputDecoration(
                    labelText: 'Prioritas',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: ['Normal', 'Tinggi']
                      .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                      .toList(),
                  onChanged: (v) =>
                      setDialogState(() => priority = v!),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isNotEmpty &&
                    contentController.text.isNotEmpty) {
                  context.read<AnnouncementProvider>().addAnnouncement(
                        Announcement(
                          id: '',
                          title: titleController.text.trim(),
                          content: contentController.text.trim(),
                          author: 'Admin HRIS',
                          publishDate: DateTime.now(),
                          priority: priority,
                        ),
                      );
                  Navigator.pop(ctx);
                  Helpers.showSnackBar(context, 'Pengumuman dibuat');
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Publikasi'),
            ),
          ],
        ),
      ),
    );
  }
}
