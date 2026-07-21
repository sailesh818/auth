import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class PractisePage extends StatefulWidget {
  const PractisePage({super.key});

  @override
  State<PractisePage> createState() => _PractisePageState();
}

class _PractisePageState extends State<PractisePage> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController authorController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController poemController = TextEditingController();
  final TextEditingController imageController = TextEditingController();
  final TextEditingController videoController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController tagsController = TextEditingController();

  bool isLoading = false;

  Future<void> uploadPoem() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    try {
      await FirebaseFirestore.instance.collection("poems").add({
        "name": nameController.text.trim(),
        "title": titleController.text.trim(),
        "author": authorController.text.trim(),
        "description": descriptionController.text.trim(),
        "poem": poemController.text.trim(),
        "imageUrl": imageController.text.trim(),
        "videoUrl": videoController.text.trim(),
        "category": categoryController.text.trim(),
        "tags": tagsController.text.trim(),
        "createdAt": FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Poem Uploaded Successfully")),
      );

      nameController.clear();
      titleController.clear();
      authorController.clear();
      descriptionController.clear();
      poemController.clear();
      imageController.clear();
      videoController.clear();
      categoryController.clear();
      tagsController.clear();

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }

    setState(() {
      isLoading = false;
    });
  }

  Widget buildField({
    required String label,
    required TextEditingController controller,
    int maxLines = 1,
    bool requiredField = true,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        validator: (value) {
          if (!requiredField) return null;
          if (value == null || value.trim().isEmpty) {
            return "Required";
          }
          return null;
        },
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    titleController.dispose();
    authorController.dispose();
    descriptionController.dispose();
    poemController.dispose();
    imageController.dispose();
    videoController.dispose();
    categoryController.dispose();
    tagsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Upload Poem"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              buildField(
                label: "Poem Name",
                controller: nameController,
              ),

              buildField(
                label: "Title",
                controller: titleController,
              ),

              buildField(
                label: "Author Name",
                controller: authorController,
              ),

              buildField(
                label: "Description",
                controller: descriptionController,
                maxLines: 3,
              ),

              buildField(
                label: "Poem",
                controller: poemController,
                maxLines: 8,
              ),

              buildField(
                label: "Image URL",
                controller: imageController,
              ),

              buildField(
                label: "Video URL (Optional)",
                controller: videoController,
                requiredField: false,
              ),

              buildField(
                label: "Category",
                controller: categoryController,
              ),

              buildField(
                label: "Tags (comma separated)",
                controller: tagsController,
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: isLoading ? null : uploadPoem,
                  child: isLoading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text(
                          "Upload",
                          style: TextStyle(fontSize: 18),
                        ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}