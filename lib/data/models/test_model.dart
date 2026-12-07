class TestQuestionModel {
  final String id;
  final String questionText;
  final List<String> options;
  final int correctOptionIndex;
  final String questionType; // e.g. "MCQ"

  const TestQuestionModel({
    required this.id,
    required this.questionText,
    required this.options,
    required this.correctOptionIndex,
    this.questionType = 'MCQ',
  });

  factory TestQuestionModel.fromJson(Map<String, dynamic> json) {
    return TestQuestionModel(
      id: json['id']?.toString() ?? '',
      questionText: json['question_text'] ?? json['question'] ?? '',
      options: json['options'] != null
          ? (json['options'] as List).map((e) => e.toString()).toList()
          : <String>[
              json['option_a']?.toString() ?? '',
              json['option_b']?.toString() ?? '',
              json['option_c']?.toString() ?? '',
              json['option_d']?.toString() ?? '',
            ].where((opt) => opt.isNotEmpty).toList(),
      correctOptionIndex: json['correct_option_index'] ?? 0,
      questionType: json['question_type'] ?? 'MCQ',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'question_text': questionText,
      'options': options,
      'correct_option_index': correctOptionIndex,
      'question_type': questionType,
    };
  }
}

class TestModel {
  final String id;
  final String title;
  final int subjectId;
  final String subjectName;
  final int semester;
  final int durationMinutes;
  final List<TestQuestionModel> questions;

  const TestModel({
    required this.id,
    required this.title,
    required this.subjectId,
    required this.subjectName,
    required this.semester,
    required this.durationMinutes,
    required this.questions,
  });

  factory TestModel.fromJson(Map<String, dynamic> json) {
    return TestModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      subjectId: json['subject_id'] ?? 0,
      subjectName: json['subject_name'] ?? '',
      semester: json['semester'] ?? 6,
      durationMinutes: json['duration_minutes'] ?? 30,
      questions: (json['questions'] as List<dynamic>?)
              ?.map((q) => TestQuestionModel.fromJson(q as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}
