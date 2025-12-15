import 'package:flutter/material.dart';
import 'package:frontend/providers/auth_provider.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Home Page")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            (auth.username != "")
                ? Text("Hello ${auth.username}")
                : const Text("This page is public."),
            const SizedBox(height: 20),

            if (!auth.isLoggedIn)
              Column(
                children: [
                  // Go to login
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/login'),
                    child: const Text("Go to Login"),
                  ),

                  const SizedBox(height: 20),
                ],
              ),

            // Try to open secret page WITHOUT login
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/secret'),
              child: const Text("Try open SECRET page (bypass test)"),
            ),
          ],
        ),
      ),
    );
  }
}
