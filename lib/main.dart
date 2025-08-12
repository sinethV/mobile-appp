import 'package:flutter/material.dart';
import 'package:classroomkindred/theme.dart';
import 'package:classroomkindred/screens/student_screen.dart';
import 'package:classroomkindred/supabase/supabase_config.dart';
import 'package:classroomkindred/backend/supabase_database_seeder.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    // Initialize Supabase
    await SupabaseConfig.initialize();
    print('✅ Supabase initialized successfully');
    
    // Seed database with sample data
    await SupabaseDatabaseSeeder.seedStudents(count: 20);
    
  } catch (e) {
    print('❌ Error initializing app: $e');
  }
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Classroom Kindred',
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.system,
      home: const StudentScreen(),
    );
  }
}
