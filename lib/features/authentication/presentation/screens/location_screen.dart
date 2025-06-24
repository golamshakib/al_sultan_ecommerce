import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../core/common/styles/custom_button.dart';
import '../../../../core/common/styles/custom_text.dart';
import '../../../../core/common/styles/custom_text_field.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/app_texts.dart';
import '../../../../core/utils/constants/enums.dart';
import '../../controllers/location_controller.dart';

class LocationScreen extends StatelessWidget {
  final String accesstoken;
  LocationScreen({super.key, required this.accesstoken});
  final Role arguments = Get.arguments as Role;
  final controller = Get.put(LocationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 120.h),
              CustomText(
                text: AppText.addLocation.tr,
                fontWeight: FontWeight.w600,
                fontSize: 24.sp,
              ),
              SizedBox(height: 8.h),
              CustomText(
                text: AppText.locationSubTitle.tr,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.light,
              ),
              SizedBox(height: 50.h),
              CustomText(text: AppText.businessName.tr, fontSize: 16.sp),
              SizedBox(height: 8.h),
              CustomTextField(
                controller: controller.businessNameController,
                hintText: AppText.enterbusinessName.tr,
              ),
              SizedBox(height: 16.h),
              CustomText(text: AppText.productCategory.tr, fontSize: 16.sp),
              SizedBox(height: 8.h),
              Obx(
                () => CustomTextField(
                  readOnly: true,
                  controller: TextEditingController(
                    text: controller.selectCategory.value,
                  ),
                  hintText: AppText.selectproductCategory.tr,
                  suffix: PopupMenuButton<CategoryItem>(
                    color: AppColors.white,
                    icon: Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.light,
                    ),
                    onSelected: controller.setCategory,
                    itemBuilder:
                        (_) =>
                            controller.categoryType
                                .map(
                                  (category) => PopupMenuItem(
                                    value: category,
                                    child: CustomText(
                                      text: category.displayText,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                )
                                .toList(),
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              CustomText(text: AppText.location.tr, fontSize: 16.sp),
              SizedBox(height: 8.h),
              CustomTextField(
                controller: controller.cityController,
                hintText: AppText.selectLocation.tr,
                readOnly: true,
                suffix: GestureDetector(
                  child: Icon(Icons.place_outlined, color: AppColors.light),
                  onTap: () {
                    controller.toggleMapVisibility();
                    showDialog(
                      context: context,
                      builder: (context) {
                        return Dialog(
                          child: SizedBox(
                            height: 400.h,
                            width: 300.w,
                            child: Obx(() {
                              final initialPosition =
                                  controller.userLocation.value ??
                                  controller.selectedLatLng.value ??
                                  const LatLng(0.0, 0.0);

                              return GoogleMap(
                                myLocationEnabled: true,
                                initialCameraPosition: CameraPosition(
                                  target: initialPosition,
                                  zoom: 14.0,
                                ),
                                onTap: (latLng) async {
                                  await controller.handleMapTap(latLng);
                                  Get.back();
                                },
                                markers:
                                    controller.selectedLatLng.value != null
                                        ? {
                                          Marker(
                                            markerId: const MarkerId(
                                              "selected",
                                            ),
                                            position:
                                                controller
                                                    .selectedLatLng
                                                    .value!,
                                          ),
                                        }
                                        : {},
                              );
                            }),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: 263.h),
              Obx(
                () =>
                    controller.isLoading.value
                        ? SpinKitWave(color: AppColors.primary, size: 30.0)
                        : CustomButton(
                          onPressed: () {
                            controller.storeLocation(accesstoken, arguments);
                          },
                          title: AppText.next.tr,
                          buttonColor: AppColors.primary,
                        ),
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
