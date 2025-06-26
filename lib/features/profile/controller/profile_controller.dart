import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import '../../../core/common/styles/app_snackbar.dart';
import '../../../core/services/Auth_service.dart';
import '../../../core/services/network_caller.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/logging/logger.dart';
import '../model/profile_model.dart';
// ignore: depend_on_referenced_packages
import 'package:http_parser/http_parser.dart';

class ProfileController extends GetxController {
  var profileModel = Rxn<ProfileModel>();
  var isLoading = false.obs;
  final nameController = TextEditingController();
  var profileImage = Rx<File?>(null);
  var imagePath = ''.obs;
  var isEditingName = false.obs;
  String? accessToken;

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final file = File(pickedFile.path);
      final fileExtension = pickedFile.path.split('.').last.toLowerCase();
      if (fileExtension == 'png' ||
          fileExtension == 'jpg' ||
          fileExtension == 'jpeg') {
        profileImage.value = file;
        imagePath.value = pickedFile.path;
        await putProfileImage();
      } else {
        AppSnackBar.showError("Only PNG, JPG, and JPEG images are allowed.");
      }
    }
  }

  Future<void> fetchProfileData() async {
    isLoading.value = true;
    try {
      final response = await NetworkCaller().getRequest(
        AppUrls.profile,
        token: "Bearer ${AuthService.token}",
      );
      if (response.isSuccess) {
        profileModel.value = ProfileModel.fromJson(response.responseData);
        nameController.text = profileModel.value?.data?.name ?? "";
      }
    } catch (e) {
      log("Fetch profile error: $e");
      AppLoggerHelper.error(e.toString());
      AppSnackBar.showError(AppText.errorDuringLogin.tr);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfile() async {
    final newName = nameController.text.trim();
    if (newName.isEmpty) {
      AppSnackBar.showError(AppText.nameError.tr);
      return;
    }

    isLoading.value = true;
    final Map<String, dynamic> requestBody = {'name': newName};
    log("Respone Body $requestBody");
    try {
      final response = await NetworkCaller().putRequest(
        AppUrls.updateProfile,
        token: "Bearer ${AuthService.token}",
        body: requestBody,
      );
      if (response.isSuccess) {
        AppSnackBar.showSuccess(AppText.updateProfile.tr);
        await fetchProfileData();
      } else {
        AppSnackBar.showError(AppText.failedProfile.tr);
      }
    } catch (e, stack) {
      AppLoggerHelper.error('Error: $e stack: $stack');
      AppSnackBar.showError(AppText.errorOccurred.tr);
    } finally {
      isLoading.value = false;
      isEditingName.value = false;
    }
  }

  void toggleEditMode() {
    if (isEditingName.value) {
      updateProfile();
    } else {
      isEditingName.value = true;
      nameController.text = profileModel.value?.data?.name ?? "";
    }
  }

  Future<void> putProfileImage() async {
    if (profileImage.value == null) return;

    accessToken = "Bearer ${AuthService.token}";
    isLoading.value = true;
    final uri = Uri.parse(AppUrls.uploadsProfilePhoto);
    final request = http.MultipartRequest('POST', uri)
      ..headers['Authorization'] = accessToken!;

    String? contentType;
    final fileExtension =
        profileImage.value!.path.split('.').last.toLowerCase();
    if (fileExtension == 'png') {
      contentType = 'image/png';
    } else if (fileExtension == 'jpg' || fileExtension == 'jpeg') {
      contentType = 'image/jpeg';
    } else if (fileExtension == 'heif') {
      contentType = 'image/heif';
    }

    request.files.add(
      await http.MultipartFile.fromPath(
        'profileImage',
        profileImage.value!.path,
        contentType: contentType != null ? MediaType.parse(contentType) : null,
      ),
    );

    try {
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        AppSnackBar.showSuccess(AppText.updateImage.tr);
        await fetchProfileData();
      } else {
        final errorResponse = jsonDecode(response.body);
        AppLoggerHelper.error('Failed response: ${errorResponse['message']}');
        AppSnackBar.showError("Failed to update image}");
      }
    } catch (e) {
      AppLoggerHelper.error('Error uploading image: $e');
      AppSnackBar.showError(AppText.errorOccurred.tr);
    } finally {
      isLoading.value = false;
    }
  }
}
