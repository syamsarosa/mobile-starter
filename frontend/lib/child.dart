import 'package:flutter/material.dart';
import 'package:frontend/providers/text_provider.dart';
import 'package:provider/provider.dart';

class Child extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  Child({super.key});

  @override
  Widget build(BuildContext context) {
    final textProvider = Provider.of<TextProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Child Page")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Message from Parent: ${textProvider.parentMessage}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: controller,
              decoration: const InputDecoration(labelText: "Message to Parent"),
            ),
            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                textProvider.setChildMessage(controller.text);
                Navigator.pop(context);
              },
              child: const Text("Send Back to Parent"),
            ),
          ],
        ),
      ),
    );
  }
}
