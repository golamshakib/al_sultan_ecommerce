import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/services/Auth_service.dart';
import '../../../core/services/network_caller.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../model/chart_model.dart';

class MessageController extends GetxController {
  final ValueNotifier<File?> rectangleImageNotifier = ValueNotifier<File?>(
    null,
  );
  final TextEditingController searchController = TextEditingController();
  var isLoading = false.obs;
  var chartModel = Rxn<ChartModel>();
  var isSearching = false.obs;
  var isDotList = <RxBool>[].obs;


  Future<void> getChartList() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2));
    try {
      final response = await NetworkCaller().getRequest(
        AppUrls.chat,
        token: 'Bearer ${AuthService.token}',
      );
      if (response.isSuccess) {
        chartModel.value = ChartModel.fromJson(response.responseData);
        // Initialize isDotList based on the number of chats
        isDotList.value = List.generate(
          chartModel.value?.data?.length ?? 0,
          (index) => true.obs,
        );
      }
    } catch (e) {
      log("Error generating mock data: $e");
    } finally {
      isLoading.value = false;
    }
  }

  String formatTime(String? dateString) {
    if (dateString == null) return '';
    final date = DateTime.tryParse(dateString);
    if (date == null) return '';

    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} min';
    if (diff.inHours < 24) return '${diff.inHours} hour';
    if (diff.inHours < 48) return 'Yesterday';

    return '${date.day} ${_monthName(date.month)} ${date.year}';
  }

  String _monthName(int month) {
    const months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month];
  }
}
