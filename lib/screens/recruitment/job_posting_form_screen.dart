import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/recruitment.dart';
import '../../providers/recruitment_provider.dart';
import '../../providers/department_provider.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/custom_text_field.dart';

class JobPostingFormScreen extends StatefulWidget {
  final JobPosting? jobPosting;

  const JobPostingFormScreen({super.key, this.jobPosting});

  @override
  State<JobPostingFormScreen> createState() => _JobPostingFormScreenState();
}

class _JobPostingFormScreenState extends State<JobPostingFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _salaryMinController = TextEditingController();
  final _salaryMaxController = TextEditingController();
  final _requirementController = TextEditingController();

  String _selectedDepartment = 'Engineering';
  String _selectedEmploymentType = 'Full-time';
  String _selectedExperienceLevel = 'Mid-level (3-5 tahun)';
  DateTime? _closingDate;
  final List<String> _requirements = [];

  bool get isEditing => widget.jobPosting != null;

  @override
  void initState() {
    super.initState();
    if (widget.jobPosting != null) {
      final job = widget.jobPosting!;
      _titleController.text = job.title;
      _locationController.text = job.location;
      _descriptionController.text = job.description;
      _salaryMinController.text = job.salaryMin.toStringAsFixed(0);
      _salaryMaxController.text = job.salaryMax.toStringAsFixed(0);
      _selectedDepartment = job.department;
      _selectedEmploymentType = job.employmentType;
      _selectedExperienceLevel = job.experienceLevel;
      _closingDate = job.closingDate;
      _requirements.addAll(job.requirements);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    _salaryMinController.dispose();
    _salaryMaxController.dispose();
    _requirementController.dispose();
    super.dispose();
  }

  void _addRequirement() {
    final text = _requirementController.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _requirements.add(text);
        _requirementController.clear();
      });
    }
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final posting = JobPosting(
        id: widget.jobPosting?.id ?? '',
        title: _titleController.text.trim(),
        department: _selectedDepartment,
        location: _locationController.text.trim(),
        employmentType: _selectedEmploymentType,
        experienceLevel: _selectedExperienceLevel,
        salaryMin: double.tryParse(_salaryMinController.text) ?? 0,
        salaryMax: double.tryParse(_salaryMaxController.text) ?? 0,
        description: _descriptionController.text.trim(),
        requirements: _requirements,
        postedDate: widget.jobPosting?.postedDate ?? DateTime.now(),
        closingDate: _closingDate,
        postedBy: 'Admin HRIS',
      );

      final provider = context.read<RecruitmentProvider>();
      if (isEditing) {
        provider.updateJobPosting(posting);
      } else {
        provider.addJobPosting(posting);
      }

      Helpers.showSnackBar(
        context,
        isEditing ? 'Lowongan diperbarui' : 'Lowongan berhasil dibuat',
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final deptProvider = context.watch<DepartmentProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Lowongan' : 'Buat Lowongan Baru'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text(
              'Simpan',
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Informasi Lowongan', style: AppTextStyles.heading3),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _titleController,
                labelText: 'Judul Posisi',
                prefixIcon: Icons.work,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Judul wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue:
                    deptProvider.departmentNames.contains(_selectedDepartment)
                        ? _selectedDepartment
                        : deptProvider.departmentNames.firstOrNull,
                decoration: InputDecoration(
                  labelText: 'Departemen',
                  prefixIcon: const Icon(Icons.business),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
                items: deptProvider.departmentNames
                    .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                    .toList(),
                onChanged: (v) => setState(() => _selectedDepartment = v!),
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _locationController,
                labelText: 'Lokasi',
                hintText: 'contoh: Jakarta (Hybrid)',
                prefixIcon: Icons.location_on,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Lokasi wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _selectedEmploymentType,
                decoration: InputDecoration(
                  labelText: 'Tipe Pekerjaan',
                  prefixIcon: const Icon(Icons.schedule),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
                items: RecruitmentProvider.employmentTypes
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (v) =>
                    setState(() => _selectedEmploymentType = v!),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _selectedExperienceLevel,
                decoration: InputDecoration(
                  labelText: 'Level Pengalaman',
                  prefixIcon: const Icon(Icons.trending_up),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
                items: RecruitmentProvider.experienceLevels
                    .map((l) => DropdownMenuItem(value: l, child: Text(l)))
                    .toList(),
                onChanged: (v) =>
                    setState(() => _selectedExperienceLevel = v!),
              ),
              const SizedBox(height: 16),
              const Text('Rentang Gaji', style: AppTextStyles.heading3),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: _salaryMinController,
                      labelText: 'Minimum',
                      prefixIcon: Icons.attach_money,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text('-', style: AppTextStyles.heading3),
                  ),
                  Expanded(
                    child: CustomTextField(
                      controller: _salaryMaxController,
                      labelText: 'Maximum',
                      prefixIcon: Icons.attach_money,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text('Batas Waktu', style: AppTextStyles.heading3),
              const SizedBox(height: 12),
              CustomTextField(
                readOnly: true,
                controller: TextEditingController(
                  text: _closingDate != null
                      ? Helpers.formatDate(_closingDate!)
                      : 'Pilih tanggal',
                ),
                prefixIcon: Icons.event,
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate:
                        _closingDate ?? DateTime.now().add(const Duration(days: 30)),
                    firstDate: DateTime.now(),
                    lastDate:
                        DateTime.now().add(const Duration(days: 365)),
                  );
                  if (date != null) setState(() => _closingDate = date);
                },
              ),
              const SizedBox(height: 16),
              const Text('Deskripsi', style: AppTextStyles.heading3),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _descriptionController,
                hintText: 'Deskripsi pekerjaan...',
                maxLines: 5,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Deskripsi wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              const Text('Persyaratan', style: AppTextStyles.heading3),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: _requirementController,
                      hintText: 'Tambah persyaratan',
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: _addRequirement,
                    icon: const Icon(Icons.add_circle),
                    color: AppColors.primary,
                    iconSize: 32,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ..._requirements.asMap().entries.map(
                    (entry) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        children: [
                          const Icon(Icons.check_circle,
                              size: 18, color: AppColors.success),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(entry.value, style: AppTextStyles.body1),
                          ),
                          IconButton(
                            icon: const Icon(Icons.remove_circle,
                                size: 18, color: AppColors.error),
                            onPressed: () {
                              setState(() => _requirements.removeAt(entry.key));
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    isEditing ? 'Perbarui Lowongan' : 'Publikasi Lowongan',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
