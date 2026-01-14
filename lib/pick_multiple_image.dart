import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_pick/media_provider.dart';
import 'package:provider/provider.dart';

class PickMultipleImage extends StatelessWidget {
  const PickMultipleImage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MediaProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Pick Multiple Images")),

      body: provider.selectedImages.isEmpty
          ? Center(child: Text('Image not selected yet !'))
          : GridView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: provider.selectedImages.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                return Image.file(
                  File(provider.selectedImages[index].path),
                  fit: BoxFit.cover,
                  width: double.infinity,
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          provider.pickMultipleImage();
        },
        child: Icon(Icons.image),
      ),
    );
  }
}
