import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static const String supabaseUrl = 'SUPABASE_URL';
  static const String supabaseAnonKey = 'SUPABASE_ANON_KEY';

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}

class SupabaseService {
  static final SupabaseClient _client = SupabaseConfig.client;

  // Generic CRUD Operations
  static Future<List<Map<String, dynamic>>> getAll(String table) async {
    return await _client.from(table).select();
  }

  static Future<Map<String, dynamic>?> getById(String table, String id) async {
    final response = await _client.from(table).select().eq('id', id).maybeSingle();
    return response;
  }

  static Future<Map<String, dynamic>> insert(String table, Map<String, dynamic> data) async {
    final response = await _client.from(table).insert(data).select().single();
    return response;
  }

  static Future<Map<String, dynamic>> update(String table, String id, Map<String, dynamic> data) async {
    final response = await _client.from(table).update(data).eq('id', id).select().single();
    return response;
  }

  static Future<void> delete(String table, String id) async {
    await _client.from(table).delete().eq('id', id);
  }

  // Student specific operations
  static Future<List<Map<String, dynamic>>> searchStudents(String query) async {
    return await _client
        .from('students')
        .select()
        .or('khmer_name.ilike.%$query%,latin_name.ilike.%$query%')
        .order('latin_name');
  }

  static Future<List<Map<String, dynamic>>> getStudentsByGender(String gender) async {
    return await _client
        .from('students')
        .select()
        .eq('gender', gender)
        .order('latin_name');
  }
}