import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'data/api_service.dart';
import 'provider/restaurant_provider.dart';
import 'provider/theme_provider.dart';
import 'ui/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => RestaurantProvider(apiService: ApiService()),
        ),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          final textTheme = TextTheme(
            displayLarge: GoogleFonts.poppins(
              fontSize: 57,
              fontWeight: FontWeight.bold,
            ),
            displayMedium: GoogleFonts.poppins(
              fontSize: 45,
              fontWeight: FontWeight.bold,
            ),
            displaySmall: GoogleFonts.poppins(
              fontSize: 36,
              fontWeight: FontWeight.w600,
            ),
            headlineLarge: GoogleFonts.poppins(
              fontSize: 32,
              fontWeight: FontWeight.w600,
            ),
            headlineMedium: GoogleFonts.poppins(
              fontSize: 28,
              fontWeight: FontWeight.w600,
            ),
            headlineSmall: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w600,
            ),
            titleLarge: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
            titleMedium: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            titleSmall: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            bodyLarge: GoogleFonts.poppins(fontSize: 16),
            bodyMedium: GoogleFonts.poppins(fontSize: 14),
            bodySmall: GoogleFonts.poppins(fontSize: 12),
            labelLarge: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            labelMedium: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
            labelSmall: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          );

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Restaurant App',

            theme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
              textTheme: textTheme,
            ),

            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.teal,
                brightness: Brightness.dark,
              ),
              textTheme: textTheme,
            ),

            themeMode: themeProvider.isDark ? ThemeMode.dark : ThemeMode.light,

            home: const HomePage(),
          );
        },
      ),
    );
  }
}
