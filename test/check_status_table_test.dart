import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  test('Check user_potd_status table', () async {
    final supabase = SupabaseClient(
      'https://teiegotruiiwhfznlzdy.supabase.co',
      'sb_publishable_HjaKq8LRf_6z3_EcVZAWpA_FuyZ9WII',
    );

    try {
      final response = await supabase.from('user_potd_status').select().limit(1);
      print('user_potd_status table exists.');
    } catch (e) {
      print('Error: $e');
    }
  });
}
