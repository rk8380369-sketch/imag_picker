import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_pick/media_provider.dart';
import 'package:image_pick/pick_multiple_image.dart';
import 'package:image_pick/video_pick.dart';
import 'package:provider/provider.dart';

class PickMyImage extends StatefulWidget {
  const PickMyImage({super.key});

  @override
  State<PickMyImage> createState() => _PickMyImageState();
}

class _PickMyImageState extends State<PickMyImage> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<MediaProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Pick image', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: CircleAvatar(
              radius: 80,
              backgroundColor: Colors.grey.shade300,
              backgroundImage: provider.selectedImage != null
                  ? FileImage(File(provider.selectedImage!.path))
                  : null,
              child: provider.selectedImage == null
                  ? const Icon(Icons.person, size: 80)
                  : null,
            ),
          ),
        ],
      ),
      bottomNavigationBar: SizedBox(
        height: 80,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.indigo,
            ),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text('Image'),
                    content: Text('Select your image source'),
                    actions: [
                      TextButton(
                        onPressed: () async {
                          provider.pickImageFromCamera();
                          Navigator.pop(context);
                        },
                        child: Text('Camera'),
                      ),
                      TextButton(
                        onPressed: () async {
                          provider.pickImageFromGallery();
                          Navigator.pop(context);
                        },
                        child: Text('Gallery'),
                      ),
                    ],
                  );
                },
              );
            },
            child: Text(
              'Select image',
              style: TextStyle(color: Colors.cyanAccent),
            ),
          ),
        ),
      ),
    );
  }
}
