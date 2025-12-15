import 'package:flutter/material.dart';
import 'package:frontend/providers/text_provider.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'child.dart';

class Secret extends StatelessWidget {
  final TextEditingController parentController = TextEditingController();

  Secret({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final textProvider = Provider.of<TextProvider>(context);

    // PAGE PROTECTION
    if (!auth.isLoggedIn) {
      Future.microtask(() {
        Navigator.pushReplacementNamed(context, '/login');
      });

      return const Scaffold(
        body: Center(child: Text("Redirecting to Login...")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Secret Page (Parent)")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome ${auth.username}, this page is protected."),
            const SizedBox(height: 10),

            Text(
              "Message from Child: ${textProvider.childMessage}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: parentController,
              decoration: const InputDecoration(hintText: "Message to Child"),
            ),
            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                textProvider.setParentMessage(parentController.text);

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Child()),
                );
              },
              child: const Text("Open Child Page"),
            ),

            const SizedBox(height: 30),

            ElevatedButton(onPressed: auth.logout, child: const Text("Logout")),
          ],
        ),
      ),
    );
  }
}
