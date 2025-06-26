import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:al_sultan_ecommerce/features/nav_bar/controllers/buyer_nav_bar_controller.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import '../../../core/common/styles/app_snackbar.dart';
import '../../../core/services/Auth_service.dart';
import '../../../core/utils/constants/app_texts.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/constants/enums.dart';
import '../../../core/utils/logging/logger.dart';
// ignore: depend_on_referenced_packages
import 'package:http_parser/http_parser.dart';

import '../../../routes/app_routes.dart';

class CategoryItem {
  final String key;
  final String displayText;
  CategoryItem(this.key, this.displayText);
}

class CreatePostController extends GetxController {
  final picker = ImagePicker();
  final RxList<File?> selectedImages =
      List<File?>.filled(3, null, growable: false).obs;

  Future<void> pickImage(int index) async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      selectedImages[index] = File(pickedFile.path);
    }
  }

  void removeImage(int index) {
    selectedImages[index] = null;
  }

  final productCategoryController = TextEditingController();
  final cityController = TextEditingController();
  final productNameController = TextEditingController();
  final brandNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final RxDouble distance = 100.0.obs;

  var isMapVisible = false.obs;
  var selectedLatLng = Rxn<LatLng>();
  final Rx<LatLng?> userLocation = Rx<LatLng?>(null);
  var selectedAddress = ''.obs;
  var selectCategory = AppText.selectServices.tr.obs;
  final RxBool isLoading = false.obs;

  final List<CategoryItem> categoryType =
      [
        CategoryItem('electronics', AppText.electronics.tr),
        CategoryItem('food', AppText.food.tr),
        CategoryItem('clothing', AppText.clothing.tr),
        CategoryItem('home', AppText.home.tr),
        CategoryItem('health', AppText.health.tr),
        CategoryItem('sports', AppText.sports.tr),
        CategoryItem('car', AppText.car.tr),
        CategoryItem('construction', AppText.construction.tr),
        CategoryItem('pharmacy', AppText.pharmacy.tr),
        CategoryItem('logistics', AppText.logistics.tr),
      ].obs;

  void toggleMapVisibility() {
    isMapVisible.value = !isMapVisible.value;
  }

  void setCategory(CategoryItem category) {
    selectCategory.value = category.displayText; // Display translated text
    productCategoryController.text = category.key; // Store untranslated key
  }

  @override
  void onInit() {
    super.onInit();
    getCurrentLocation();
  }

  Future<void> getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        AppSnackBar.showError(AppText.locationServicesDisabled.tr);
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          AppSnackBar.showError(AppText.locationPermissionDenied.tr);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        AppSnackBar.showError(AppText.locationPermissionPermanentlyDenied.tr);
        return;
      }

      Position position = await Geolocator.getCurrentPosition();
      userLocation.value = LatLng(position.latitude, position.longitude);
    } catch (e) {
      log("Error getting location: $e");
      AppSnackBar.showError(
        AppText.errorGettingLocation.tr.replaceFirst('%s', e.toString()),
      );
    }
  }

  Future<void> handleMapTap(LatLng latLng) async {
    selectedLatLng.value = latLng;

    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        latLng.latitude,
        latLng.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        String fullAddress =
            "${place.street}, ${place.locality}, ${place.country}";

        selectedAddress.value = fullAddress;
        cityController.text = fullAddress;
      }
    } catch (e) {
      AppLoggerHelper.error(e.toString());
      AppSnackBar.showError(
        AppText.errorFetchingAddress.tr.replaceFirst('%s', e.toString()),
      );
    }
  }

  // Helper method to convert string category key to StoreCategory enum
  StoreCategory? _mapStringToStoreCategory(String categoryKey) {
    switch (categoryKey) {
      case 'electronics':
        return StoreCategory.ELECTRONICS;
      case 'food':
        return StoreCategory.FOOD_GROCERIES;
      case 'clothing':
        return StoreCategory.CLOTHING_SHOES;
      case 'home':
        return StoreCategory.HOME_LIVING;
      case 'health':
        return StoreCategory.HEALTH_BEAUTY;
      case 'sports':
        return StoreCategory.SPORTS_OUTDOORS;
      case 'car':
        return StoreCategory.CARS_SPARE_PARTS;
      case 'construction':
        return StoreCategory.CONSTRUCTION_HARDWARE;
      case 'pharmacy':
        return StoreCategory.PHARMACY_MEDICAL;
      case 'logistics':
        return StoreCategory.LOGISTICS_SERVICES;
      default:
        return null;
    }
  }

  Future<void> createPost() async {
    final productName = productNameController.text.trim();
    final productCategory = productCategoryController.text.trim();
    final city = cityController.text.trim();
    final brandName = brandNameController.text.trim();
    final description = descriptionController.text.trim();

    if (productName.isEmpty ||
        productCategory.isEmpty ||
        city.isEmpty ||
        brandName.isEmpty ||
        description.isEmpty) {
      AppSnackBar.showError(AppText.pleaseFillAllFields.tr);
      return;
    }

    if (selectedLatLng.value == null) {
      AppSnackBar.showError(AppText.pleaseSelectLocation.tr);
      return;
    }

    // Map the productCategory key to StoreCategory enum
    final storeCategory = _mapStringToStoreCategory(productCategory);
    if (storeCategory == null) {
      AppSnackBar.showError(AppText.invalidStoreCategory.tr);
      return;
    }

    isLoading.value = true;

    final requestBody = {
      'productName': productName,
      'brandName': brandName,
      'category': storeCategory.toString().split('.').last,
      'description': description,
      'distance': distance.value,
      'address': city,
      'latitude': selectedLatLng.value!.latitude,
      'longitude': selectedLatLng.value!.longitude,
    };

    log("$requestBody");

    try {
      final uri = Uri.parse(AppUrls.post);
      final request =
          http.MultipartRequest('POST', uri)
            ..headers['Authorization'] = "Bearer ${AuthService.token!}"
            ..fields['bodyData'] = jsonEncode(requestBody);

      for (var image in selectedImages) {
        if (image != null) {
          final extension = image.path.split('.').last.toLowerCase();
          if (['jpg', 'jpeg', 'png'].contains(extension)) {
            request.files.add(
              await http.MultipartFile.fromPath(
                'productImage',
                image.path,
                contentType: MediaType('image', extension),
              ),
            );
          } else {
            AppSnackBar.showError(
              AppText.invalidFileType.tr.replaceFirst('%s', image.path),
            );
            return;
          }
        }
      }
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        AppSnackBar.showSuccess(AppText.postCreatedSuccess.tr);
        clearForm();
        final bottomNavController = Get.find<BuyerNavBarController>();
        bottomNavController.changeIndex(1);
        Get.toNamed(AppRoute.buyerNavBar);
      } else {
        AppSnackBar.showError(AppText.failedToCreatePost.tr);
        log("Failed to create service: ${response.body}");
      }
    } catch (e) {
      AppSnackBar.showError(AppText.errorCreatingPost.tr);
      AppLoggerHelper.error(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void clearForm() {
    productNameController.clear();
    productCategoryController.clear();
    cityController.clear();
    brandNameController.clear();
    descriptionController.clear();
    selectedImages.fillRange(0, selectedImages.length, null);
    selectCategory.value = AppText.selectServices.tr;
    selectedLatLng.value = null;
    selectedAddress.value = '';
    distance.value = 100.0;
  }
}
