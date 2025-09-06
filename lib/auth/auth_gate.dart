import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Correct imports → adjust if your folder names differ
import 'package:flutter_application_1/pages/login_page.dart';
import 'package:flutter_application_1/pages/chat_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context, snapshot) {
        // Show loader while waiting for stream
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Get session safely
        final session = snapshot.data?.session;

        if (session == null) {
          // User is NOT logged in → LoginPage
          return const LoginPage();
        } else {
          // User IS logged in → ChatPage
          return const ChatPage();
        }
      },
    );
  }
}
