import 'package:flutter/material.dart';
import 'package:image_pick/pick_image.dart';
import 'package:image_pick/pick_multiple_image.dart';
import 'package:image_pick/video_pick.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Media Picker'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PickMyImage()),
                );
              },
              child: const Text('Camera & Gallery'),
            ),
          ),
          const SizedBox(height: 25),

          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const PickMultipleImage()),
                );
              },
              child: const Text('Multi Image'),
            ),
          ),
          const SizedBox(height: 25),

          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const VideoPick()),
                );
              },
              child: const Text('Video picker'),
            ),
          ),
        ],
      ),
    );
  }
}
