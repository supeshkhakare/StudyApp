class POTDModel {
  final int semester;
  final int? subjectId;
  final String question;
  final String optionA;
  final String optionB;
  final String optionC;
  final String optionD;
  final String correctAnswer;
  final String? updatedAt;

  POTDModel({
    required this.semester,
    this.subjectId,
    required this.question,
    required this.optionA,
    required this.optionB,
    required this.optionC,
    required this.optionD,
    required this.correctAnswer,
    this.updatedAt,
  });

  factory POTDModel.fromJson(Map<String, dynamic> json) {
    return POTDModel(
      semester: json['semester'],
      subjectId: json['subject_id'],
      question: json['question'],
      optionA: json['option_a'],
      optionB: json['option_b'],
      optionC: json['option_c'],
      optionD: json['option_d'],
      correctAnswer: json['correct_answer'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'semester': semester,
      'subject_id': subjectId,
      'question': question,
      'option_a': optionA,
      'option_b': optionB,
      'option_c': optionC,
      'option_d': optionD,
      'correct_answer': correctAnswer,
      'updated_at': updatedAt,
    };
  }

  List<String> get options => [optionA, optionB, optionC, optionD];
  
  String getOptionByLetter(String letter) {
    switch (letter.toUpperCase()) {
      case 'A': return optionA;
      case 'B': return optionB;
      case 'C': return optionC;
      case 'D': return optionD;
      default: return '';
    }
  }
}
