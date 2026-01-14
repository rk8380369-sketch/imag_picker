import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';

class MediaProvider with ChangeNotifier {
  var picker = ImagePicker();
  XFile? selectedImage;
  List<XFile> selectedImages = [];

  Future<void> pickImageFromCamera() async {
    final image = await picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      selectedImage = image;
      notifyListeners();
    }
  }

  Future<void> pickImageFromGallery() async {
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImage = image;
      notifyListeners();
    }
  }

  Future<void> pickMultipleImage() async {
    final images = await picker.pickMultiImage();
    if (images.isNotEmpty) {
      selectedImages = images;
      notifyListeners();
    }
  }
}
