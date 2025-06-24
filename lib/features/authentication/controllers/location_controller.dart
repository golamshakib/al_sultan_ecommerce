import 'dart:developer';

import 'package:al_sultan_ecommerce/core/common/styles/app_snackbar.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:al_sultan_ecommerce/features/authentication/presentation/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../core/services/network_caller.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/constants/enums.dart';
import '../../../core/utils/logging/logger.dart';

// Helper class to store category key and display text
class CategoryItem {
  final String key;
  final String displayText;
  CategoryItem(this.key, this.displayText);
}

class LocationController extends GetxController {
  final businessNameController = TextEditingController();
  final productCategoryController = TextEditingController();
  final cityController = TextEditingController();
  var isMapVisible = false.obs;
  var selectedLatLng = Rxn<LatLng>();
  final Rx<LatLng?> userLocation = Rx<LatLng?>(null);
  var selectedAddress = ''.obs;
  var selectCategory = AppText.selectServices.tr.obs;
  final RxBool isLoading = false.obs;

  // List of categories with untranslated keys and translated display text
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

  Future<void> storeLocation(String token, Role arguments) async {
    final businessname = businessNameController.text.trim();
    final productCategory = productCategoryController.text.trim();
    final city = cityController.text.trim();

    if (businessname.isEmpty || productCategory.isEmpty || city.isEmpty) {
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
      'businessName': businessname,
      'storeCategory': storeCategory.toString().split('.').last,
      'address': city,
      'latitude': selectedLatLng.value!.latitude,
      'longitude': selectedLatLng.value!.longitude,
    };

    try {
      final response = await NetworkCaller().postRequest(
        AppUrls.stores,
        body: requestBody,
        token: "Bearer $token",
      );

      log("$requestBody $token");
      if (response.isSuccess) {
        AppSnackBar.showSuccess(AppText.storeCreatedSuccess.tr);
        Get.offAll(() => LoginScreen(), arguments: arguments);
      } else {
        AppSnackBar.showError(AppText.failedToCreateStore.tr);
      }
    } catch (e) {
      log('Error storing location: $e');
      AppLoggerHelper.error('Error storing location: $e');
      AppSnackBar.showError(
        AppText.errorStoringLocation.tr.replaceFirst('%s', e.toString()),
      );
    } finally {
      isLoading.value = false;
    }
  }
}
