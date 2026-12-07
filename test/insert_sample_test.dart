import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  test('Insert sample problem', () async {
    final supabase = SupabaseClient(
      'https://teiegotruiiwhfznlzdy.supabase.co',
      'sb_publishable_HjaKq8LRf_6z3_EcVZAWpA_FuyZ9WII',
    );

    final sampleProblem = {
      'semester': 6,
      'subject_name': 'Cloud Computing',
      'question': 'What is the main benefit of serverless computing?',
      'option_a': 'Total control over hardware',
      'option_b': 'Automatic scaling and no server management',
      'option_c': 'Fixed monthly costs',
      'option_d': 'Faster network speeds',
      'correct_answer': 'B',
      'updated_at': DateTime.now().toIso8601String(),
    };

    try {
      await supabase.from('daily_problems').insert(sampleProblem);
      print('Inserted sample problem successfully!');
    } catch (e) {
      print('Error inserting: $e');
    }
  });
}
