import 'package:al_sultan_ecommerce/core/common/styles/custom_text.dart';
import 'package:al_sultan_ecommerce/core/common/styles/custom_text_field.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_colors.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_sizer.dart';
import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:al_sultan_ecommerce/features/buyer_post_create/controller/create_post_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class PostInformation extends StatelessWidget {
  final controller = Get.put(CreatePostController());
  PostInformation({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.h),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.stock),
        borderRadius: BorderRadius.circular(21.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: AppText.postInformation.tr,
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
          ),
          SizedBox(height: 16.h),
          CustomText(
            text: AppText.productName.tr,
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
          ),
          SizedBox(height: 6.h),
          CustomTextField(
            controller: controller.productNameController,
            hintText: AppText.enterProductName.tr,
          ),
          SizedBox(height: 16.h),
          CustomText(
            text: AppText.brandName.tr,
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
          ),
          SizedBox(height: 6.h),
          CustomTextField(
            controller: controller.brandNameController,
            hintText: AppText.enterBrandName.tr,
          ),
          SizedBox(height: 16.h),
          CustomText(
            text: AppText.productCategory.tr,
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
          ),
          SizedBox(height: 6.h),
          Obx(
            () => CustomTextField(
              readOnly: true,
              controller: TextEditingController(
                text: controller.selectCategory.value,
              ),
              hintText: AppText.selectproductCategory.tr,
              suffix: PopupMenuButton<CategoryItem>(
                color: AppColors.white,
                icon: Icon(Icons.keyboard_arrow_down, color: AppColors.light),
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
          CustomText(
            text: AppText.address.tr,
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
          ),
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
                                        markerId: const MarkerId("selected"),
                                        position:
                                            controller.selectedLatLng.value!,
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
          SizedBox(height: 16.h),
          CustomText(
            text: AppText.description.tr,
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
          ),
          SizedBox(height: 6.h),
          CustomTextField(
            maxLine: 5,
            controller: controller.descriptionController,
            hintText: AppText.enterProductDescription.tr,
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                text: AppText.distance.tr,
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
              ),
              Obx(
                () => CustomText(
                  text: "${controller.distance.value.toInt()} km",
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          SizedBox(height: 6.h),
          Obx(
            () => Slider(
              value: controller.distance.value,
              min: 1,
              max: 100,
              divisions: 100,
              activeColor: AppColors.primary,
              inactiveColor: AppColors.stock,
              onChanged: (value) {
                controller.distance.value = value;
              },
            ),
          ),
        ],
      ),
    );
  }
}
