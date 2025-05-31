import 'dart:developer';

import 'package:get/get.dart';

class SubscriptionController extends GetxController {
  var selectedPlan = ''.obs;

  void selectMonth() {
    selectedPlan.value = 'Month';
    log('Selected Month Plan (\$7.99 USD)');
  }

  void selectYear() {
    selectedPlan.value = 'Year';
    log('Selected Year Plan (\$59.99 USD)');
  }
}
