import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/common/styles/app_snackbar.dart';

class ProfileController extends GetxController {
  final nameController = TextEditingController();
  var selectedImage = Rx<File?>(null);
  var imagePath = ''.obs;
  var isEditingName = false.obs;

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final file = File(pickedFile.path);

      // Check if the selected image has a valid extension (PNG, JPG, or JPEG)
      final fileExtension = pickedFile.path.split('.').last.toLowerCase();
      if (fileExtension == 'png' ||
          fileExtension == 'jpg' ||
          fileExtension == 'jpeg') {
        selectedImage.value = file;
        imagePath.value = pickedFile.path;
        // await putImage();
      } else {
        // Show an error message if the file type is not allowed
        AppSnackBar.showError("Only PNG, JPG, and JPEG images are allowed.");
      }
    }
  }

  void updateName(String newName) {
    if (newName.isNotEmpty) {
      nameController.text = newName;
    } else {
      AppSnackBar.showError("Name cannot be empty.");
    }
  }
}
