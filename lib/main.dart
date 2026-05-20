import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'providers/trips_provider.dart';
import 'screens/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const TripsApp());
}

class TripsApp extends StatelessWidget {
  const TripsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TripsProvider(),
      child: MaterialApp(
        title: 'Trips & Bookings',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.dark(
            primary: const Color(0xFF1DB954),
            surface: const Color(0xFF161B22),
            background: const Color(0xFF0D1117),
          ),
          scaffoldBackgroundColor: const Color(0xFF0D1117),
          fontFamily: 'SF Pro Display', // Falls back to system font
          useMaterial3: true,
        ),
        home: const LoginScreen(),
      ),
    );
  }
}
