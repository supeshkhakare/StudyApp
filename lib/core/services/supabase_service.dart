import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static const String _supabaseUrl = 'https://teiegotruiiwhfznlzdy.supabase.co';
  static const String _supabaseAnonKey = 'sb_publishable_HjaKq8LRf_6z3_EcVZAWpA_FuyZ9WII';

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: _supabaseUrl,
      anonKey: _supabaseAnonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
