import 'package:supabase_flutter/supabase_flutter.dart';
import '../data_sources/auth_remote_data_source.dart';
import '../models/user_model.dart';
import 'study_repository.dart';

class AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final StudyRepository _studyRepository;

  AuthRepository(this._remoteDataSource, this._studyRepository);

  Future<UserModel> signUp({
    required String email,
    required String password,
    required String fullName,
    Map<String, dynamic>? metadata,
  }) async {
    final response = await _remoteDataSource.signUp(
      email: email,
      password: password,
      fullName: fullName,
      metadata: metadata,
    );
    
    if (response.user == null) throw 'Sign up failed';
    
    final user = UserModel.fromSupabaseUser(response.user!);
    
    // Immediate fallback: Try to save to public.users in case the DB trigger hasn't run yet
    try {
      await _studyRepository.saveUser(user);
      print('[DEBUG] App-side profile creation successful for ${user.email}');
    } catch (e) {
      // We don't throw here because the user is already authenticated
      print('[DEBUG] App-side profile creation failed (might be handled by trigger): $e');
    }
    
    return user;
  }

  Future<UserModel> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final response = await _remoteDataSource.signInWithEmail(
      email: email,
      password: password,
    );
    if (response.user == null) throw 'Sign in failed';
    return UserModel.fromSupabaseUser(response.user!);
  }

  Future<UserModel> signInWithGoogle() async {
    final response = await _remoteDataSource.signInWithGoogle();
    if (response.user == null) throw 'Google Sign in failed';
    final user = UserModel.fromSupabaseUser(response.user!);
    await _studyRepository.saveUser(user);
    return user;
  }

  Future<void> signOut() async {
    await _remoteDataSource.signOut();
  }

  UserModel? get currentUser {
    final user = _remoteDataSource.currentUser;
    return user != null ? UserModel.fromSupabaseUser(user) : null;
  }

  Stream<UserModel?> get onAuthStateChanged {
    return _remoteDataSource.authStateChanges.asyncMap((event) async {
      final user = event.session?.user;
      if (user != null) {
        // Try to get user from DB first
        final dbUser = await _studyRepository.getUser(user.id);
        final authUser = UserModel.fromSupabaseUser(user);
        
        if (dbUser != null) {
          // Merge student_id from Auth metadata into the DB user
          return dbUser.copyWith(studentId: authUser.studentId);
        } else {
          // Auto-repair: If user is in Auth but not in DB, save them now
          try {
            print('[DEBUG] Auto-repair: Saving missing profile for ${authUser.email}');
            await _studyRepository.saveUser(authUser);
          } catch (e) {
            print('[DEBUG] Auto-repair failed: $e');
          }
          return authUser;
        }
      }
      return null;
    });
  }

  Future<UserModel?> getUserProfile(String userId) async {
    return await _studyRepository.getUser(userId);
  }
}
