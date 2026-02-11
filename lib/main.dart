import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'theme/app_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://hiqsboouybqagibgdado.supabase.co",
    anonKey: "sb_publishable_g_75_NLJTuz239eXEkZp_Q_2Xb_pCSV",
  );
  runApp(const CheckItApp());
}

class CheckItApp extends StatelessWidget {
  const CheckItApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CheckIt',
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}
