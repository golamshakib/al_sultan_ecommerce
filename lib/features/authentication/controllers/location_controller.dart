import 'dart:developer';

import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../core/utils/logging/logger.dart';

class LocationController extends GetxController {
  final businessNameController = TextEditingController();
  final productCategoryController = TextEditingController();
  final cityController = TextEditingController();
  var isMapVisible = false.obs;
  var selectedLatLng = Rxn<LatLng>();
  final Rx<LatLng?> userLocation = Rx<LatLng?>(null);
  var selectedAddress = ''.obs;
  var selectCategory = "Select services".obs;

  void toggleMapVisibility() {
    isMapVisible.value = !isMapVisible.value;
  }

  final List<String> categoryType =
      [
        AppText.electronics.tr,
        AppText.food.tr,
        AppText.clothing.tr,
        AppText.home.tr,
        AppText.health.tr,
        AppText.sports.tr,
        AppText.car.tr,
        AppText.construction.tr,
        AppText.pharmacy.tr,
        AppText.logistics.tr,
      ].obs;

  void setCategory(String category) {
    selectCategory.value = category;
    productCategoryController.text = category;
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
        // Location services are not enabled
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return;
      }

      Position position = await Geolocator.getCurrentPosition();
      userLocation.value = LatLng(position.latitude, position.longitude);
    } catch (e) {
      log("Error getting location: $e");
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

        // Store both full address and city name
        selectedAddress.value = fullAddress;
        cityController.text = fullAddress; // Only show city name in the field
      }
    } catch (e) {
      AppLoggerHelper.error(e.toString());
      // cityController.text = AppText.locationError.tr;
    }
  }
}
