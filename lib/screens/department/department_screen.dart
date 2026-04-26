import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/department_provider.dart';
import '../../models/department.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/custom_text_field.dart';
import '../../utils/helpers.dart';

class DepartmentScreen extends StatelessWidget {
  const DepartmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Departemen'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showDepartmentForm(context),
          ),
        ],
      ),
      body: Consumer<DepartmentProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.departments.isEmpty) {
            return const EmptyState(
              icon: Icons.business,
              title: 'Belum ada departemen',
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: provider.departments.length,
            itemBuilder: (context, index) {
              final dept = provider.departments[index];
              final positions = provider.getPositionsByDepartment(dept.id);
              return CustomCard(
                onTap: () => _showDepartmentDetail(context, dept, positions),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.business,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                dept.name,
                                style: AppTextStyles.body1
                                    .copyWith(fontWeight: FontWeight.w600),
                              ),
                              if (dept.description != null)
                                Text(
                                  dept.description!,
                                  style: AppTextStyles.body2,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${dept.employeeCount}',
                              style: AppTextStyles.heading3.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                            const Text('karyawan', style: AppTextStyles.caption),
                          ],
                        ),
                      ],
                    ),
                    if (dept.headName != null) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.person, size: 16,
                              color: AppColors.textSecondary),
                          const SizedBox(width: 4),
                          Text(
                            'Kepala: ${dept.headName}',
                            style: AppTextStyles.caption,
                          ),
                          const Spacer(),
                          if (dept.location != null) ...[
                            const Icon(Icons.location_on, size: 16,
                                color: AppColors.textSecondary),
                            const SizedBox(width: 4),
                            Text(dept.location!, style: AppTextStyles.caption),
                          ],
                        ],
                      ),
                    ],
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showDepartmentDetail(
      BuildContext context, Department dept, List<Position> positions) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        maxChildSize: 0.9,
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
              Text(dept.name, style: AppTextStyles.heading2),
              if (dept.description != null) ...[
                const SizedBox(height: 8),
                Text(dept.description!, style: AppTextStyles.body2),
              ],
              const SizedBox(height: 16),
              if (dept.headName != null)
                _InfoTile(
                    icon: Icons.person, label: 'Kepala', value: dept.headName!),
              if (dept.location != null)
                _InfoTile(
                    icon: Icons.location_on,
                    label: 'Lokasi',
                    value: dept.location!),
              _InfoTile(
                icon: Icons.people,
                label: 'Jumlah Karyawan',
                value: '${dept.employeeCount}',
              ),
              const SizedBox(height: 16),
              const Text('Jabatan', style: AppTextStyles.heading3),
              const SizedBox(height: 8),
              if (positions.isEmpty)
                const Text('Belum ada jabatan', style: AppTextStyles.body2),
              ...positions.map((pos) => ListTile(
                    leading: const Icon(Icons.work, color: AppColors.primary),
                    title: Text(pos.name),
                    subtitle: Text('Level: ${pos.level}'),
                    dense: true,
                  )),
            ],
          ),
        ),
      ),
    );
  }

  void _showDepartmentForm(BuildContext context) {
    final nameController = TextEditingController();
    final descController = TextEditingController();
    final headController = TextEditingController();
    final locationController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Departemen'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(
                controller: nameController,
                labelText: 'Nama Departemen',
                prefixIcon: Icons.business,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: descController,
                labelText: 'Deskripsi',
                prefixIcon: Icons.description,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: headController,
                labelText: 'Kepala Departemen',
                prefixIcon: Icons.person,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: locationController,
                labelText: 'Lokasi',
                prefixIcon: Icons.location_on,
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
              if (nameController.text.isNotEmpty) {
                context.read<DepartmentProvider>().addDepartment(
                      Department(
                        id: '',
                        name: nameController.text.trim(),
                        description: descController.text.trim(),
                        headName: headController.text.trim(),
                        location: locationController.text.trim(),
                      ),
                    );
                Navigator.pop(ctx);
                Helpers.showSnackBar(context, 'Departemen ditambahkan');
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: 8),
          Text('$label: ', style: AppTextStyles.body2),
          Text(value, style: AppTextStyles.body1),
        ],
      ),
    );
  }
}
