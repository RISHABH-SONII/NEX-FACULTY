class FacultyProfile {
  final String id;
  final String authUserId;
  final String email;
  final String? username;
  final String displayName;
  final String? education;
  final String? experience;
  final List<String> subjects;
  final List<String> exams;
  final List<String> classes;
  final String? bio;
  final int onboardingStep;
  final bool onboardingCompleted;
  final String profileStatus;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const FacultyProfile({
    required this.id,
    required this.authUserId,
    required this.email,
    required this.username,
    required this.displayName,
    required this.education,
    required this.experience,
    required this.subjects,
    required this.exams,
    required this.classes,
    required this.bio,
    required this.onboardingStep,
    required this.onboardingCompleted,
    required this.profileStatus,
    required this.createdAt,
    required this.updatedAt,
  });

  factory FacultyProfile.fromJson(Map<String, dynamic> json) {
    return FacultyProfile(
      id: json['id']?.toString() ?? '',
      authUserId: json['authUserId']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      username: json['username']?.toString(),
      displayName: json['displayName']?.toString() ?? '',
      education: json['education']?.toString(),
      experience: json['experience']?.toString(),
      subjects: _stringList(json['subjects']),
      exams: _stringList(json['exams']),
      classes: _stringList(json['classes']),
      bio: json['bio']?.toString(),
      onboardingStep: (json['onboardingStep'] as num?)?.toInt() ?? 0,
      onboardingCompleted: json['onboardingCompleted'] == true,
      profileStatus: json['profileStatus']?.toString() ?? 'INCOMPLETE',
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? ''),
      updatedAt: DateTime.tryParse(json['updatedAt']?.toString() ?? ''),
    );
  }

  static List<String> _stringList(dynamic value) {
    if (value is! List) return const [];
    return value.map((item) => item.toString()).toList();
  }
}
