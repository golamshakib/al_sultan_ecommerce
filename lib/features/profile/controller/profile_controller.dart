import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/common/styles/app_snackbar.dart';
import '../model/profile_model.dart';

class ProfileController extends GetxController {
  var profileModel = Rxn<ProfileModel>();
  var isLoading = false.obs;
  final nameController = TextEditingController();
  var selectedImage = Rx<File?>(null);
  var imagePath = ''.obs;
  var isEditingName = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize with demo data
    setDemoData();
    // Optionally fetch real data
    fetchProfileData();
  }

  void setDemoData() {
    // Set demo profile data
    profileModel.value = ProfileModel(
      success: true,
      message: "Demo data loaded",
      data: Data(
        id: "1",
        name: "John Doe",
        image:
            "https://images.unsplash.com/photo-1494790108377-be9c29b29330?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60",
        location: "New York",
      ),
    );
    nameController.text = profileModel.value?.data?.name ?? "Demo User";
  }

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
      // Update the profile model with the new name
      if (profileModel.value != null && profileModel.value!.data != null) {
        profileModel.value!.data!.name = newName;
        profileModel.refresh(); // Notify UI of changes
      }
    } else {
      AppSnackBar.showError("Name cannot be empty.");
    }
  }

  Future<void> fetchProfileData() async {
    isLoading.value = true;
    // try {
    //   final response = await NetworkCaller().getRequest(
    //     AppUrls.profile,
    //     token: AuthService.token,
    //   );
    //   if (response.isSuccess) {
    //     profileModel.value = ProfileModel.fromJson(response.responseData);
    //     nameController.text = profileModel.value?.data?.name ?? "Demo User";
    //   }
    // } catch (e) {
    //   AppSnackBar.showError("Failed to fetch profile data.");
    // } finally {
    //   isLoading.value = false;
    // }
    isLoading.value = false; // For demo purposes
  }
}
