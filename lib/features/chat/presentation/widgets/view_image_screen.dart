import 'package:al_sultan_ecommerce/core/utils/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/common/widgets/custom_app_bar.dart';

class ViewImageScreen extends StatelessWidget {
  const ViewImageScreen({super.key, this.imageUrl});
  final String? imageUrl;
  @override
  Widget build(BuildContext context) {
    if (imageUrl == null) {
      return Scaffold(
        appBar: CustomAppBar(title: AppText.image.tr),
        body: Center(child: Icon(Icons.broken_image, size: 100)),
      );
    } else if (imageUrl!.isEmpty) {
      return Scaffold(
        appBar: CustomAppBar(title: AppText.image.tr),
        body: Center(child: Icon(Icons.broken_image, size: 100)),
      );
    } else {
      return Scaffold(
        appBar: CustomAppBar(title: AppText.image.tr),
        body: Center(child: Image.network(imageUrl ?? "")),
      );
    }
  }
}
