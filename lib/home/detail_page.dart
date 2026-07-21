import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final DocumentSnapshot poem;

  const DetailPage({
    super.key,
    required this.poem,
  });

  @override
  Widget build(BuildContext context) {
    final data = poem.data() as Map<String, dynamic>;

    Timestamp? timestamp = data["createdAt"];
    String uploadDate = "";

    if (timestamp != null) {
      final date = timestamp.toDate();
      uploadDate =
          "${date.day}/${date.month}/${date.year}";
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(data["title"] ?? "Poem"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// Image
            Image.network(
              data["imageUrl"] ?? "",
              width: double.infinity,
              height: 280,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) {
                return Container(
                  height: 280,
                  color: Colors.grey.shade300,
                  child: const Center(
                    child: Icon(Icons.image, size: 70),
                  ),
                );
              },
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    data["title"] ?? "",
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "By ${data["author"] ?? ""}",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Chip(
                    label: Text(data["category"] ?? ""),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Description",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    data["description"] ?? "",
                    style: const TextStyle(
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Poem",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      data["poem"] ?? "",
                      style: const TextStyle(
                        fontSize: 18,
                        height: 1.7,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  if ((data["videoUrl"] ?? "").toString().isNotEmpty) ...[
                    const Text(
                      "Video",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    SelectableText(
                      data["videoUrl"],
                      style: const TextStyle(
                        color: Colors.blue,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 25),
                  ],

                  const Text(
                    "Tags",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 8,
                    children: (data["tags"] ?? "")
                        .toString()
                        .split(",")
                        .where((tag) => tag.trim().isNotEmpty)
                        .map(
                          (tag) => Chip(
                            label: Text(tag.trim()),
                          ),
                        )
                        .toList(),
                  ),

                  const SizedBox(height: 25),

                  Text(
                    "Uploaded: $uploadDate",
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}