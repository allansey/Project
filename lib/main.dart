import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'providers/auth_provider.dart';
import 'providers/course_provider.dart';
import 'providers/application_provider.dart';
import 'providers/favourites_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/auth_wrapper.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/course_search_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables
  // await dotenv.load(fileName: '.env');

  // Initialize Supabase
  await Supabase.initialize(
    url: 'https://darfvuqkjxdqhdhkjtlx.supabase.co',
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImRhcmZ2dXFranhkcWhkaGtqdGx4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTM1MzE0NDgsImV4cCI6MjA2OTEwNzQ0OH0.xFX3lEbfOnBepuIt4Tv_6dP4ia1LvGE2EGUh-ybK__8",
    // authCallbackUrlHostname: 'login-callback',
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CourseProvider()),
        ChangeNotifierProvider(create: (_) => ApplicationProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const UniversityApp(),
    ),
  );
}

class UniversityApp extends StatelessWidget {
  const UniversityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'KNUST Programme Finder',
          theme: ThemeData(
            primarySwatch: Colors.blue,
            scaffoldBackgroundColor: Colors.grey[100],
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              elevation: 1,
            ),
            inputDecorationTheme: const InputDecorationTheme(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
            ),
            brightness: Brightness.light,
          ),
          darkTheme: ThemeData(
            primarySwatch: Colors.blue,
            scaffoldBackgroundColor: Colors.grey[900],
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              elevation: 1,
            ),
            inputDecorationTheme: const InputDecorationTheme(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
            ),
            brightness: Brightness.dark,
          ),
          themeMode: themeProvider.themeMode,
          home: const AuthWrapper(),
          debugShowCheckedModeBanner: false,
          // Add routes here instead of in MultiProvider
          routes: {
            '/home': (context) => HomeScreen(),
            '/profile': (context) => ProfileScreen(),
            '/course-search': (context) => CourseSearchScreen(),
            // ... other routes
          },
        );
      },
    );
  }
}
