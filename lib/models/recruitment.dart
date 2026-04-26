class JobPosting {
  final String id;
  final String title;
  final String department;
  final String location;
  final String employmentType;
  final String experienceLevel;
  final double salaryMin;
  final double salaryMax;
  final String description;
  final List<String> requirements;
  final String status;
  final DateTime postedDate;
  final DateTime? closingDate;
  final int applicantCount;
  final String postedBy;

  JobPosting({
    required this.id,
    required this.title,
    required this.department,
    required this.location,
    this.employmentType = 'Full-time',
    this.experienceLevel = 'Mid-level',
    this.salaryMin = 0,
    this.salaryMax = 0,
    this.description = '',
    this.requirements = const [],
    this.status = 'Aktif',
    required this.postedDate,
    this.closingDate,
    this.applicantCount = 0,
    this.postedBy = 'HRD',
  });

  JobPosting copyWith({
    String? id,
    String? title,
    String? department,
    String? location,
    String? employmentType,
    String? experienceLevel,
    double? salaryMin,
    double? salaryMax,
    String? description,
    List<String>? requirements,
    String? status,
    DateTime? postedDate,
    DateTime? closingDate,
    int? applicantCount,
    String? postedBy,
  }) {
    return JobPosting(
      id: id ?? this.id,
      title: title ?? this.title,
      department: department ?? this.department,
      location: location ?? this.location,
      employmentType: employmentType ?? this.employmentType,
      experienceLevel: experienceLevel ?? this.experienceLevel,
      salaryMin: salaryMin ?? this.salaryMin,
      salaryMax: salaryMax ?? this.salaryMax,
      description: description ?? this.description,
      requirements: requirements ?? this.requirements,
      status: status ?? this.status,
      postedDate: postedDate ?? this.postedDate,
      closingDate: closingDate ?? this.closingDate,
      applicantCount: applicantCount ?? this.applicantCount,
      postedBy: postedBy ?? this.postedBy,
    );
  }
}

class Candidate {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String jobPostingId;
  final String jobTitle;
  final String status;
  final DateTime appliedDate;
  final String? resumeUrl;
  final String? coverLetter;
  final String? notes;
  final List<InterviewSchedule> interviews;
  final String? education;
  final String? experience;
  final double? expectedSalary;
  final String? source;

  Candidate({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.jobPostingId,
    required this.jobTitle,
    this.status = 'Applied',
    required this.appliedDate,
    this.resumeUrl,
    this.coverLetter,
    this.notes,
    this.interviews = const [],
    this.education,
    this.experience,
    this.expectedSalary,
    this.source,
  });

  Candidate copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? jobPostingId,
    String? jobTitle,
    String? status,
    DateTime? appliedDate,
    String? resumeUrl,
    String? coverLetter,
    String? notes,
    List<InterviewSchedule>? interviews,
    String? education,
    String? experience,
    double? expectedSalary,
    String? source,
  }) {
    return Candidate(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      jobPostingId: jobPostingId ?? this.jobPostingId,
      jobTitle: jobTitle ?? this.jobTitle,
      status: status ?? this.status,
      appliedDate: appliedDate ?? this.appliedDate,
      resumeUrl: resumeUrl ?? this.resumeUrl,
      coverLetter: coverLetter ?? this.coverLetter,
      notes: notes ?? this.notes,
      interviews: interviews ?? this.interviews,
      education: education ?? this.education,
      experience: experience ?? this.experience,
      expectedSalary: expectedSalary ?? this.expectedSalary,
      source: source ?? this.source,
    );
  }
}

class InterviewSchedule {
  final String id;
  final String candidateId;
  final String interviewerName;
  final DateTime dateTime;
  final String type;
  final String? location;
  final String status;
  final String? feedback;
  final int? rating;

  InterviewSchedule({
    required this.id,
    required this.candidateId,
    required this.interviewerName,
    required this.dateTime,
    this.type = 'Interview',
    this.location,
    this.status = 'Dijadwalkan',
    this.feedback,
    this.rating,
  });
}
