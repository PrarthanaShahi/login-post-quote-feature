import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internshipproject/features/auth/presentation/provider/auth_provider.dart';
import 'package:internshipproject/features/auth/presentation/screens/home_screen.dart';
import 'package:internshipproject/features/auth/presentation/screens/login_screen.dart';
import 'package:internshipproject/features/posts/presentation/screens/posts_screen.dart';

class Loader extends ConsumerWidget {
  const Loader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (auth != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const PostsScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      }
    });

    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.black),
            SizedBox(height: 20),
            Text("Checking secure session...", style: TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}
