import 'package:flutter/material.dart';
import 'package:glownest_app/Screen/splash_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'utils/colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://vjogdzoiokhuoimnsjzz.supabase.co',
    anonKey: 'sb_publishable_74n66ktcSFmZkGWMeZup8A_RqdOft_R',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<void> _delaySplash() async {
    await Future.delayed(const Duration(seconds: 9));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GlowNest',

      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
        fontFamily: 'Poppins',

        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Colors.transparent,
        ),
      ),

      home: FutureBuilder(
        future: _delaySplash(),
        builder: (context, snapshot) {
          return const SplashScreen();
        },
      ),
    );
  }
}
