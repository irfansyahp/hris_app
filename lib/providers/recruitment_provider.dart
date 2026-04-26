import 'package:flutter/material.dart';
import '../models/recruitment.dart';
import 'package:uuid/uuid.dart';

class RecruitmentProvider extends ChangeNotifier {
  List<JobPosting> _jobPostings = [];
  List<Candidate> _candidates = [];
  bool _isLoading = false;

  List<JobPosting> get jobPostings => _jobPostings;
  List<Candidate> get candidates => _candidates;
  bool get isLoading => _isLoading;

  List<JobPosting> get activePostings =>
      _jobPostings.where((j) => j.status == 'Aktif').toList();
  List<JobPosting> get closedPostings =>
      _jobPostings.where((j) => j.status == 'Ditutup').toList();

  int get totalOpenPositions => activePostings.length;
  int get totalCandidates => _candidates.length;
  int get newApplicants =>
      _candidates.where((c) => c.status == 'Applied').length;
  int get inProcess => _candidates
      .where((c) =>
          c.status == 'Screening' ||
          c.status == 'Interview' ||
          c.status == 'Offered')
      .length;

  void loadData() {
    _isLoading = true;
    notifyListeners();
    _jobPostings = _getDummyJobPostings();
    _candidates = _getDummyCandidates();
    _isLoading = false;
    notifyListeners();
  }

  void addJobPosting(JobPosting posting) {
    final newPosting = posting.copyWith(id: const Uuid().v4());
    _jobPostings.insert(0, newPosting);
    notifyListeners();
  }

  void updateJobPosting(JobPosting posting) {
    final index = _jobPostings.indexWhere((j) => j.id == posting.id);
    if (index != -1) {
      _jobPostings[index] = posting;
      notifyListeners();
    }
  }

  void closeJobPosting(String id) {
    final index = _jobPostings.indexWhere((j) => j.id == id);
    if (index != -1) {
      _jobPostings[index] = _jobPostings[index].copyWith(status: 'Ditutup');
      notifyListeners();
    }
  }

  void addCandidate(Candidate candidate) {
    final newCandidate = candidate.copyWith(id: const Uuid().v4());
    _candidates.insert(0, newCandidate);
    final jobIndex =
        _jobPostings.indexWhere((j) => j.id == candidate.jobPostingId);
    if (jobIndex != -1) {
      _jobPostings[jobIndex] = _jobPostings[jobIndex].copyWith(
        applicantCount: _jobPostings[jobIndex].applicantCount + 1,
      );
    }
    notifyListeners();
  }

  void updateCandidateStatus(String candidateId, String newStatus) {
    final index = _candidates.indexWhere((c) => c.id == candidateId);
    if (index != -1) {
      _candidates[index] = _candidates[index].copyWith(status: newStatus);
      notifyListeners();
    }
  }

  void updateCandidateNotes(String candidateId, String notes) {
    final index = _candidates.indexWhere((c) => c.id == candidateId);
    if (index != -1) {
      _candidates[index] = _candidates[index].copyWith(notes: notes);
      notifyListeners();
    }
  }

  List<Candidate> getCandidatesByJob(String jobPostingId) {
    return _candidates
        .where((c) => c.jobPostingId == jobPostingId)
        .toList();
  }

  List<Candidate> getCandidatesByStatus(String status) {
    return _candidates.where((c) => c.status == status).toList();
  }

  JobPosting? getJobPostingById(String id) {
    try {
      return _jobPostings.firstWhere((j) => j.id == id);
    } catch (_) {
      return null;
    }
  }

  static const List<String> candidateStatuses = [
    'Applied',
    'Screening',
    'Interview',
    'Offered',
    'Hired',
    'Rejected',
  ];

  static const List<String> employmentTypes = [
    'Full-time',
    'Part-time',
    'Contract',
    'Internship',
    'Freelance',
  ];

  static const List<String> experienceLevels = [
    'Fresh Graduate',
    'Junior (1-3 tahun)',
    'Mid-level (3-5 tahun)',
    'Senior (5-10 tahun)',
    'Lead/Principal (10+ tahun)',
  ];

  List<JobPosting> _getDummyJobPostings() {
    final now = DateTime.now();
    return [
      JobPosting(
        id: 'job-1',
        title: 'Senior Flutter Developer',
        department: 'Engineering',
        location: 'Jakarta (Hybrid)',
        employmentType: 'Full-time',
        experienceLevel: 'Senior (5-10 tahun)',
        salaryMin: 25000000,
        salaryMax: 40000000,
        description:
            'Kami mencari Senior Flutter Developer yang berpengalaman untuk bergabung dengan tim Engineering kami. Kandidat ideal memiliki pengalaman minimal 5 tahun dalam pengembangan mobile dan familiar dengan arsitektur clean code.',
        requirements: [
          'Pengalaman 5+ tahun di Flutter/Dart',
          'Memahami state management (Provider, BLoC, Riverpod)',
          'Pengalaman dengan REST API dan GraphQL',
          'Familiar dengan CI/CD pipeline',
          'Kemampuan problem solving yang baik',
        ],
        status: 'Aktif',
        postedDate: now.subtract(const Duration(days: 5)),
        closingDate: now.add(const Duration(days: 25)),
        applicantCount: 12,
        postedBy: 'Budi Santoso',
      ),
      JobPosting(
        id: 'job-2',
        title: 'UI/UX Designer',
        department: 'Engineering',
        location: 'Jakarta (On-site)',
        employmentType: 'Full-time',
        experienceLevel: 'Mid-level (3-5 tahun)',
        salaryMin: 15000000,
        salaryMax: 25000000,
        description:
            'Dicari UI/UX Designer kreatif untuk mendesain pengalaman pengguna yang luar biasa. Bertanggung jawab untuk riset pengguna, wireframing, prototyping, dan design system.',
        requirements: [
          'Pengalaman 3+ tahun sebagai UI/UX Designer',
          'Mahir menggunakan Figma atau Sketch',
          'Portfolio yang menunjukkan desain mobile & web',
          'Pemahaman tentang design system',
          'Kemampuan komunikasi yang baik',
        ],
        status: 'Aktif',
        postedDate: now.subtract(const Duration(days: 10)),
        closingDate: now.add(const Duration(days: 20)),
        applicantCount: 8,
        postedBy: 'Siti Rahayu',
      ),
      JobPosting(
        id: 'job-3',
        title: 'Marketing Specialist',
        department: 'Marketing',
        location: 'Jakarta (Hybrid)',
        employmentType: 'Full-time',
        experienceLevel: 'Junior (1-3 tahun)',
        salaryMin: 8000000,
        salaryMax: 15000000,
        description:
            'Bergabunglah dengan tim Marketing kami sebagai Marketing Specialist. Anda akan bertanggung jawab untuk merencanakan dan mengeksekusi kampanye pemasaran digital.',
        requirements: [
          'Pengalaman 1-3 tahun di digital marketing',
          'Familiar dengan Google Ads, Meta Ads',
          'Kemampuan analisis data marketing',
          'Kreatif dan up-to-date dengan tren',
          'Kemampuan copywriting yang baik',
        ],
        status: 'Aktif',
        postedDate: now.subtract(const Duration(days: 3)),
        closingDate: now.add(const Duration(days: 27)),
        applicantCount: 15,
        postedBy: 'Dewi Lestari',
      ),
      JobPosting(
        id: 'job-4',
        title: 'Finance Staff',
        department: 'Finance',
        location: 'Jakarta (On-site)',
        employmentType: 'Full-time',
        experienceLevel: 'Fresh Graduate',
        salaryMin: 6000000,
        salaryMax: 10000000,
        description:
            'Posisi ini terbuka untuk fresh graduate yang memiliki latar belakang akuntansi atau keuangan.',
        requirements: [
          'S1 Akuntansi / Keuangan',
          'IPK minimal 3.00',
          'Menguasai Microsoft Excel',
          'Teliti dan detail-oriented',
          'Fresh graduate dipersilakan',
        ],
        status: 'Ditutup',
        postedDate: now.subtract(const Duration(days: 45)),
        closingDate: now.subtract(const Duration(days: 15)),
        applicantCount: 30,
        postedBy: 'Ahmad Hidayat',
      ),
    ];
  }

  List<Candidate> _getDummyCandidates() {
    final now = DateTime.now();
    return [
      Candidate(
        id: 'cand-1',
        name: 'Andi Prasetyo',
        email: 'andi.prasetyo@gmail.com',
        phone: '081234560001',
        jobPostingId: 'job-1',
        jobTitle: 'Senior Flutter Developer',
        status: 'Interview',
        appliedDate: now.subtract(const Duration(days: 4)),
        education: 'S1 Teknik Informatika - Universitas Indonesia',
        experience: '6 tahun sebagai Mobile Developer',
        expectedSalary: 35000000,
        source: 'LinkedIn',
        notes: 'Kandidat sangat potensial. Pengalaman Flutter 4 tahun.',
        interviews: [
          InterviewSchedule(
            id: 'int-1',
            candidateId: 'cand-1',
            interviewerName: 'Budi Santoso',
            dateTime: now.add(const Duration(days: 2)),
            type: 'Technical Interview',
            location: 'Meeting Room A',
            status: 'Dijadwalkan',
          ),
        ],
      ),
      Candidate(
        id: 'cand-2',
        name: 'Sari Dewi',
        email: 'sari.dewi@gmail.com',
        phone: '081234560002',
        jobPostingId: 'job-1',
        jobTitle: 'Senior Flutter Developer',
        status: 'Screening',
        appliedDate: now.subtract(const Duration(days: 3)),
        education: 'S1 Sistem Informasi - ITB',
        experience: '5 tahun sebagai Software Engineer',
        expectedSalary: 30000000,
        source: 'Job Portal',
      ),
      Candidate(
        id: 'cand-3',
        name: 'Rizky Fadillah',
        email: 'rizky.fadillah@gmail.com',
        phone: '081234560003',
        jobPostingId: 'job-1',
        jobTitle: 'Senior Flutter Developer',
        status: 'Applied',
        appliedDate: now.subtract(const Duration(days: 1)),
        education: 'S1 Teknik Informatika - UGM',
        experience: '7 tahun sebagai Full Stack Developer',
        expectedSalary: 38000000,
        source: 'Referral',
      ),
      Candidate(
        id: 'cand-4',
        name: 'Putri Ayu',
        email: 'putri.ayu@gmail.com',
        phone: '081234560004',
        jobPostingId: 'job-2',
        jobTitle: 'UI/UX Designer',
        status: 'Offered',
        appliedDate: now.subtract(const Duration(days: 8)),
        education: 'S1 Desain Komunikasi Visual - ITS',
        experience: '4 tahun sebagai UI/UX Designer',
        expectedSalary: 20000000,
        source: 'LinkedIn',
        notes: 'Portfolio sangat bagus. Sudah ditawarkan posisi.',
      ),
      Candidate(
        id: 'cand-5',
        name: 'Dimas Kurniawan',
        email: 'dimas.kurniawan@gmail.com',
        phone: '081234560005',
        jobPostingId: 'job-3',
        jobTitle: 'Marketing Specialist',
        status: 'Applied',
        appliedDate: now.subtract(const Duration(days: 2)),
        education: 'S1 Manajemen - Universitas Airlangga',
        experience: '2 tahun di digital marketing agency',
        expectedSalary: 12000000,
        source: 'Job Portal',
      ),
      Candidate(
        id: 'cand-6',
        name: 'Nina Safitri',
        email: 'nina.safitri@gmail.com',
        phone: '081234560006',
        jobPostingId: 'job-2',
        jobTitle: 'UI/UX Designer',
        status: 'Rejected',
        appliedDate: now.subtract(const Duration(days: 9)),
        education: 'S1 Desain Grafis - Binus',
        experience: '2 tahun sebagai Graphic Designer',
        expectedSalary: 18000000,
        source: 'Job Portal',
        notes: 'Kurang pengalaman di UX research.',
      ),
      Candidate(
        id: 'cand-7',
        name: 'Bagus Wicaksono',
        email: 'bagus.w@gmail.com',
        phone: '081234560007',
        jobPostingId: 'job-4',
        jobTitle: 'Finance Staff',
        status: 'Hired',
        appliedDate: now.subtract(const Duration(days: 40)),
        education: 'S1 Akuntansi - Universitas Padjadjaran',
        experience: 'Fresh Graduate, IPK 3.75',
        expectedSalary: 8000000,
        source: 'Campus Recruitment',
        notes: 'Sudah diterima dan mulai bekerja bulan April.',
      ),
    ];
  }
}
