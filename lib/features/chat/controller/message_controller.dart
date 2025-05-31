import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/chart_model.dart';

class MessageController extends GetxController {
  final ValueNotifier<File?> rectangleImageNotifier = ValueNotifier<File?>(
    null,
  );
  final TextEditingController searchController = TextEditingController();
  var isLoading = false.obs;
  var chartModel = Rxn<ChartModel>();
  var isSearching = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Load mock chat list when controller is initialized
    getChartList();
  }

  Future<void> getChartList() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2));
    try {
      // Populate chartModel with mock data
      chartModel.value = _generateMockChartModel();
    } catch (e) {
      log("Error generating mock data: $e");
    } finally {
      isLoading.value = false;
    }
  }

  ChartModel _generateMockChartModel() {
    return ChartModel(
      success: true,
      statusCode: 200,
      message: "Success",
      data: [
        Data(
          conversationId: "conv_001",
          user: User(
            id: "user_001",
            name: "John Doe",
            email: "john.doe@example.com",
            profileImage:
                "https://images.unsplash.com/photo-1494790108377-be9c29b29330?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60",
          ),
          lastMessage: "Hey, how's it going?",
          lastMessageDate:
              DateTime.now()
                  .subtract(const Duration(minutes: 5))
                  .toIso8601String(),
        ),
        Data(
          conversationId: "conv_002",
          user: User(
            id: "user_002",
            name: "Jane Smith",
            email: "jane.smith@example.com",
            profileImage:
                "https://images.unsplash.com/photo-1517841905240-472988babdf9?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60",
          ),
          lastMessage: "Can we meet tomorrow?",
          lastMessageDate:
              DateTime.now()
                  .subtract(const Duration(hours: 2))
                  .toIso8601String(),
        ),
        Data(
          conversationId: "conv_003",
          user: User(
            id: "user_003",
            name: "Alice Johnson",
            email: "alice.johnson@example.com",
            profileImage:
                "https://images.unsplash.com/photo-1534528741775-53994a69daeb?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60",
          ),
          lastMessage: "Thanks for the update!",
          lastMessageDate:
              DateTime.now()
                  .subtract(const Duration(days: 1))
                  .toIso8601String(),
        ),
        Data(
          conversationId: "conv_004",
          user: User(
            id: "user_004",
            name: "Bob Williams",
            email: "bob.williams@example.com",
            profileImage:
                "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=60",
          ),
          lastMessage: "Check out this link!",
          lastMessageDate:
              DateTime.now()
                  .subtract(const Duration(hours: 10))
                  .toIso8601String(),
        ),
      ],
    );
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
