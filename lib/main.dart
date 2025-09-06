import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_application_1/auth/auth_gate.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://hmynvqfiizgojjihdtog.supabase.co",
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhteW52cWZpaXpnb2pqaWhkdG9nIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTcxNDAwODksImV4cCI6MjA3MjcxNjA4OX0.jHBgzoWBKVcC__0Sd0Sun7VJJ1CeYJt1Rvno1CgvBXI",
  );

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthGate(),
    );
  }
}
