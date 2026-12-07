class UserProfileModel {
  final String name;
  final String rollNumber;
  final String profileImageUrl;
  final String email;
  final String college;
  final String semester;
  final String branch;

  UserProfileModel({
    required this.name,
    required this.rollNumber,
    required this.profileImageUrl,
    required this.email,
    required this.college,
    required this.semester,
    required this.branch,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      name: json['name'] ?? '',
      rollNumber: json['rollNumber'] ?? '',
      profileImageUrl: json['profileImageUrl'] ?? '',
      email: json['email'] ?? '',
      college: json['college'] ?? '',
      semester: json['semester'] ?? '',
      branch: json['branch'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'rollNumber': rollNumber,
      'profileImageUrl': profileImageUrl,
      'email': email,
      'college': college,
      'semester': semester,
      'branch': branch,
    };
  }

  // Adding a copyWith method for easier state updates
  UserProfileModel copyWith({
    String? name,
    String? rollNumber,
    String? profileImageUrl,
    String? email,
    String? college,
    String? semester,
    String? branch,
  }) {
    return UserProfileModel(
      name: name ?? this.name,
      rollNumber: rollNumber ?? this.rollNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      email: email ?? this.email,
      college: college ?? this.college,
      semester: semester ?? this.semester,
      branch: branch ?? this.branch,
    );
  }
}
