import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  test('Check Supabase data', () async {
    final supabase = SupabaseClient(
      'https://teiegotruiiwhfznlzdy.supabase.co',
      'sb_publishable_HjaKq8LRf_6z3_EcVZAWpA_FuyZ9WII',
    );

    final response = await supabase
        .from('daily_problems')
        .select();
    
    print('Total problems in daily_problems: ${response.length}');
    for (var row in response) {
      print('Semester: ${row['semester']}, Question: ${row['question']}');
    }
  });
}
