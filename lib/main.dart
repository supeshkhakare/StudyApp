import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/themes/app_theme.dart';
import 'core/services/supabase_service.dart';
import 'data/data_sources/auth_remote_data_source.dart';
import 'data/data_sources/study_remote_data_source.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/study_repository.dart';
import 'view_model/providers/auth_provider.dart';
import 'view_model/providers/nav_provider.dart';
import 'view_model/providers/profile_provider.dart';
import 'view_model/providers/study_provider.dart';
import 'view_model/providers/study_plan_provider.dart';
import 'view_model/providers/potd_provider.dart';
import 'data/data_sources/potd_remote_data_source.dart';
import 'data/repositories/potd_repository.dart';
import 'data/data_sources/task_remote_data_source.dart';
import 'data/repositories/task_repository.dart';
import 'view/screens/splash/splash_screen.dart';
import 'view/screens/auth/login_screen.dart';
import 'view/screens/main_screen.dart';
import 'routes/app_routes.dart';

import 'data/data_sources/performance_remote_data_source.dart';
import 'data/repositories/performance_repository.dart';
import 'view_model/providers/performance_provider.dart';
import 'view_model/providers/task_provider.dart';
import 'view_model/providers/chatbot_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Supabase
  await SupabaseService.initialize();
  
  // Initialize SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  
  final studyRemoteDataSource = StudyRemoteDataSource(SupabaseService.client);
  final studyRepository = StudyRepository(studyRemoteDataSource);

  // Setup Dependencies
  final authRemoteDataSource = AuthRemoteDataSource(SupabaseService.client);
  final authRepository = AuthRepository(authRemoteDataSource, studyRepository);

  final potdRemoteDataSource = POTDRemoteDataSource(SupabaseService.client);
  final potdRepository = POTDRepository(potdRemoteDataSource, prefs);

  final performanceRemoteDataSource = PerformanceRemoteDataSource(SupabaseService.client);
  final performanceRepository = PerformanceRepository(performanceRemoteDataSource);

  final taskRemoteDataSource = TaskRemoteDataSource(SupabaseService.client);
  final taskRepository = TaskRepository(taskRemoteDataSource);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(authRepository)),
        ChangeNotifierProvider(create: (_) => NavProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
        ChangeNotifierProvider(create: (_) => StudyProvider(studyRepository)),
        ChangeNotifierProvider(create: (_) => StudyPlanProvider()),
        ChangeNotifierProvider(create: (_) => POTDProvider(potdRepository)),
        ChangeNotifierProvider(create: (_) => PerformanceProvider(performanceRepository)),
        ChangeNotifierProvider(create: (_) => TaskProvider(taskRepository)),
        ChangeNotifierProvider(create: (_) => ChatbotProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NextLearn',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRoutes.generateRoute,
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // We start with SplashScreen. Once that's done, it will handle initial navigation
    // based on session state, or we can handle it here directly.
    // The user wanted SplashScreen first.
    return const SplashScreen();
  }
}
