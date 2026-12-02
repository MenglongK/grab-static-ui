import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/grab_home_screen.dart';
import 'theme/grab_colors.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const GrabApp());
}

class GrabApp extends StatelessWidget {
  const GrabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: GrabColors.lightGreyBg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: GrabColors.primaryGreen,
          primary: GrabColors.primaryGreen,
        ),
        fontFamily: 'Roboto',
      ),
      home: const GrabHomeScreen(),
    );
  }
}
