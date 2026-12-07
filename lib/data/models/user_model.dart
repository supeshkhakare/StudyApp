class UserModel {
  final String id;
  final String name;
  final String email;
  final String? studentId;
  final String? college;
  final String? branch;
  final int? semester;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.studentId,
    this.college,
    this.branch,
    this.semester,
    required this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      studentId: json['student_id'],
      college: json['college'],
      branch: json['branch'],
      semester: json['semester'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  factory UserModel.fromSupabaseUser(dynamic user) {
    return UserModel(
      id: user.id,
      name: user.userMetadata?['full_name'] ?? '',
      email: user.email ?? '',
      studentId: user.userMetadata?['student_id'],
      college: user.userMetadata?['college'],
      branch: user.userMetadata?['branch'],
      semester: user.userMetadata?['semester'],
      createdAt: DateTime.parse(user.createdAt ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'student_id': studentId,
      'college': college,
      'branch': branch,
      'semester': semester,
      'created_at': createdAt.toIso8601String(),
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? studentId,
    String? college,
    String? branch,
    int? semester,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      studentId: studentId ?? this.studentId,
      college: college ?? this.college,
      branch: branch ?? this.branch,
      semester: semester ?? this.semester,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
