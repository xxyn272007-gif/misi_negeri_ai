import 'package:flutter/material.dart';

class NewsCard extends StatelessWidget {
  const NewsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.newspaper),
        title: const Text("Berita Kedinasan"),
        subtitle: const Text(
          "Informasi terbaru seputar CPNS, Kedinasan, dan BUMN.",
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {},
      ),
    );
  }
}