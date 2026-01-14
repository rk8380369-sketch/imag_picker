import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class VideoPick extends StatefulWidget {
  const VideoPick({super.key});

  @override
  State<VideoPick> createState() => _VideoPickState();
}

class _VideoPickState extends State<VideoPick> {
  var picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Container(
              width: 270,
              height: 220,
              color: Colors.grey.shade200,
            ),
          ),
          const SizedBox(height: 80),
          Center(
            child: ElevatedButton(
              onPressed: () async {
                final vid = await picker.pickVideo(source: ImageSource.camera);
                if (vid != null) {
                  setState(() {
                    var selectedVideo = vid;
                  });
                }
                Navigator.pop(context);
              },
              child: const Text('Record video'),
            ),
          ),
        ],
      ),
    );
  }
}
