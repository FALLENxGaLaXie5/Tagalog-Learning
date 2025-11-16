// lib/services/user_service.dart
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tagalog_learning/data/models/user_model.dart';

class UserService {
  final SupabaseClient _client = Supabase.instance.client;

  Future<List<UserModel>> getAllUsers() async
  {
    try
    {
      final response = await _client.from('users').select().order('username');
      return response.map<UserModel>((userData) => UserModel.fromJson(userData)).toList();
    }
    catch (e)
    {
      throw Exception('Failed to load users: $e');
    }
  }
}