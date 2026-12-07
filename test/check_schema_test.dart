import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  test('Check schema', () async {
    final supabase = SupabaseClient(
      'https://teiegotruiiwhfznlzdy.supabase.co',
      'sb_publishable_HjaKq8LRf_6z3_EcVZAWpA_FuyZ9WII',
    );

    final response = await supabase.rpc('get_table_columns', params: {'table_name': 'daily_problems'});
    print('Columns: $response');
  });
}
