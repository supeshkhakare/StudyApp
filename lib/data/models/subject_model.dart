class SubjectModel {
  final int id;
  final String name;
  final int semester;
  final String? pdfUrl;

  SubjectModel({
    required this.id,
    required this.name,
    required this.semester,
    this.pdfUrl,
  });

  factory SubjectModel.fromJson(Map<String, dynamic> json) {
    return SubjectModel(
      id: json['id'],
      name: json['name'] ?? '',
      semester: json['semester'] ?? 0,
      pdfUrl: json['pdf_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'semester': semester,
      'pdf_url': pdfUrl,
    };
  }
}
