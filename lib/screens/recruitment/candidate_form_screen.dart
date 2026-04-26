import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/recruitment.dart';
import '../../providers/recruitment_provider.dart';
import '../../utils/constants.dart';
import '../../utils/helpers.dart';
import '../../widgets/custom_text_field.dart';

class CandidateFormScreen extends StatefulWidget {
  final JobPosting jobPosting;

  const CandidateFormScreen({super.key, required this.jobPosting});

  @override
  State<CandidateFormScreen> createState() => _CandidateFormScreenState();
}

class _CandidateFormScreenState extends State<CandidateFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _educationController = TextEditingController();
  final _experienceController = TextEditingController();
  final _expectedSalaryController = TextEditingController();
  final _coverLetterController = TextEditingController();
  String _source = 'Job Portal';

  final List<String> _sources = [
    'Job Portal',
    'LinkedIn',
    'Referral',
    'Website',
    'Campus Recruitment',
    'Lainnya',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _educationController.dispose();
    _experienceController.dispose();
    _expectedSalaryController.dispose();
    _coverLetterController.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final candidate = Candidate(
        id: '',
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        jobPostingId: widget.jobPosting.id,
        jobTitle: widget.jobPosting.title,
        appliedDate: DateTime.now(),
        education: _educationController.text.trim(),
        experience: _experienceController.text.trim(),
        expectedSalary: double.tryParse(_expectedSalaryController.text),
        coverLetter: _coverLetterController.text.trim(),
        source: _source,
      );

      context.read<RecruitmentProvider>().addCandidate(candidate);
      Helpers.showSnackBar(context, 'Kandidat berhasil ditambahkan');
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Kandidat'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.work, color: AppColors.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Melamar untuk:',
                            style: AppTextStyles.caption,
                          ),
                          Text(
                            widget.jobPosting.title,
                            style: AppTextStyles.body1
                                .copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text('Data Pribadi', style: AppTextStyles.heading3),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _nameController,
                labelText: 'Nama Lengkap',
                prefixIcon: Icons.person,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Nama wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _emailController,
                labelText: 'Email',
                prefixIcon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Email wajib diisi';
                  if (!v.contains('@')) return 'Format email tidak valid';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _phoneController,
                labelText: 'No. Telepon',
                prefixIcon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Telepon wajib diisi' : null,
              ),
              const SizedBox(height: 20),
              const Text('Kualifikasi', style: AppTextStyles.heading3),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _educationController,
                labelText: 'Pendidikan',
                hintText: 'contoh: S1 Teknik Informatika - UI',
                prefixIcon: Icons.school,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _experienceController,
                labelText: 'Pengalaman',
                hintText: 'contoh: 5 tahun sebagai Flutter Developer',
                prefixIcon: Icons.work_history,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _expectedSalaryController,
                labelText: 'Gaji yang Diharapkan',
                prefixIcon: Icons.attach_money,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _source,
                decoration: InputDecoration(
                  labelText: 'Sumber',
                  prefixIcon: const Icon(Icons.source),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
                items: _sources
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => setState(() => _source = v!),
              ),
              const SizedBox(height: 16),
              const Text('Cover Letter', style: AppTextStyles.heading3),
              const SizedBox(height: 12),
              CustomTextField(
                controller: _coverLetterController,
                hintText: 'Tulis cover letter...',
                maxLines: 5,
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
                  child: const Text(
                    'Simpan Kandidat',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
