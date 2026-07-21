import 'package:flutter/material.dart';

class ContinueLearningCard extends StatelessWidget {
  const ContinueLearningCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.school),
        ),
        title: const Text(
          "Lanjutkan Belajar",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: const Text(
          "Roadmap Kedinasan • Langkah 5 dari 20",
        ),
        trailing: ElevatedButton(
          onPressed: () {},
          child: const Text("Lanjut"),
        ),
      ),
    );
  }
}