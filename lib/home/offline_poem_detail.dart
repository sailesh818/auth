import 'package:flutter/material.dart';

class OfflinePoemDetail extends StatelessWidget {
  final Map poem;

  const OfflinePoemDetail({
    super.key,
    required this.poem,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(poem["title"]),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              poem["imageUrl"],
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    poem["title"],
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "By ${poem["author"]}",
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    poem["description"],
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 25),
                  Text(
                    poem["poem"],
                    style: const TextStyle(
                      fontSize: 20,
                      height: 1.8,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}