import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gymtracker/constants/theme.dart';
import 'package:gymtracker/model/exercise_model.dart';
import 'package:gymtracker/model/set_entery_model.dart';
import 'package:gymtracker/model/user_model.dart';
import 'package:gymtracker/model/workout_log_model.dart';
import 'package:gymtracker/screens/about_screen.dart';
import 'package:gymtracker/screens/ai_screen.dart';
import 'package:gymtracker/screens/edit_profile_screen.dart';
import 'package:gymtracker/screens/focus_area_screen.dart';
import 'package:gymtracker/screens/live_workout_screen.dart';
import 'package:gymtracker/screens/main_screen.dart';
import 'package:gymtracker/screens/results_screen.dart';
import 'package:gymtracker/screens/search_screen.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(WorkoutLogAdapter());
  Hive.registerAdapter(SetEntryAdapter());

  Hive.registerAdapter(UserProfileAdapter()); //
  try {
    await dotenv.load(fileName: ".env");
    print("Environment variables loaded successfully");
  } catch (e) {
    print("Warning: Could not load .env file: $e");
    // You can choose to provide fallback values here or
    // keep going if the API isn't strictly required for startup
  }
  await Hive.openBox<UserProfile>('userProfileBox');
  await Hive.openBox('activityData');
  await Hive.openBox<WorkoutLog>('workouts');
  await Hive.openBox<WorkoutLog>('active_session');
  await Hive.openBox<Exercise>('exercises');
  // Hive.box('userProfileBox').clear();
  runApp(ProviderScope(child: myApp()));
}

class myApp extends StatelessWidget {
  myApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: AppTheme.getTheme(AppTheme.midnight),
      builder: EasyLoading.init(),
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
    );
  }

  final _router = GoRouter(
    debugLogDiagnostics: false,
    routes: [
      GoRoute(
        name: 'home',
        path: '/',
        builder: (context, state) => MainScreen(),
      ),
      GoRoute(
        name: 'liveworkout',
        path: '/liveworkout',
        builder: (context, state) => LiveWorkoutScreen(),
      ),
      GoRoute(
        name: 'search',
        path: '/search',
        builder: (context, state) => SearchScreen(),
      ),
      GoRoute(
        name: 'results',
        path: '/results',
        builder: (context, state) => ResultsScreen(),
      ),
      GoRoute(
        name: 'edit-profile',
        path: '/edit-profile',
        builder: (context, state) => EditProfileScreen(),
      ),
      GoRoute(
        name: 'focus-area',
        path: '/focus-area',
        builder: (context, state) => EditFocusArea(),
      ),
      GoRoute(
        name: 'ai-screen',
        path: '/ai-screen',
        builder: (context, state) => AiScreen(),
      ),
      GoRoute(
        name: 'about-screen',
        path: '/about-screen',
        builder: (context, state) => InformationScreen(),
      ),
    ],
  );
}
