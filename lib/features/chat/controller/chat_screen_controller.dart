import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
// ignore: depend_on_referenced_packages
import 'package:http_parser/http_parser.dart';
import '../../../core/services/Auth_service.dart';
import '../../../core/utils/constants/app_urls.dart';
import 'web_socket_client.dart';

class ChatScreenController extends GetxController {
  final TextEditingController textController = TextEditingController();
  final WebSocketClient socketClient = WebSocketClient();

  var messages = <Map<String, dynamic>>[].obs;
  RxBool showAttuchIcon = true.obs;
  RxString selectedImage = "".obs;
  RxString roomId = "".obs;
  RxString generatedImageLink = "".obs;
  RxBool isSending = false.obs; // Track sending state for UI feedback

  @override
  void onInit() {
    super.onInit();
    socketClient.connect(AppUrls.socketUrl);
    socketClient.setOnMessageReceived((message) {
      log("Raw WebSocket Message Received: $message");
      _handleIncomingMessage(message);
    });
  }

  void showSendbox() {
    if (textController.text.isEmpty && selectedImage.value.isEmpty) {
      showAttuchIcon.value = true;
    } else {
      showAttuchIcon.value = false;
    }
  }

  // Create Chat room
  Future<void> createChatRoom({required String user2Id}) async {
    final user1ID = AuthService.userID;
    log("$user1ID is user 1 id");
    socketClient.joinRoom(user1ID, user2Id);
  }

  // Upload image to server
  Future<String?> uploadImage(String imagePath) async {
    try {
      final uri = Uri.parse(AppUrls.sendFileMessage); // Use correct endpoint
      final request = http.MultipartRequest('POST', uri)
        ..headers['Authorization'] = "Bearer ${AuthService.token!}";
      if (imagePath.isNotEmpty) {
        final extension = imagePath.split('.').last.toLowerCase();
        if (['jpg', 'jpeg', 'png'].contains(extension)) {
          request.files.add(
            await http.MultipartFile.fromPath(
              'fileImage',
              imagePath,
              contentType: MediaType('image', extension),
            ),
          );
        }
      }
      isSending.value = true; // Show loading indicator
      final response = await request.send();
      final responseBody = await response.stream.bytesToString();
      final decodedResponse = jsonDecode(responseBody);
      log(responseBody);

      if (response.statusCode == 200 &&
          decodedResponse['success'] == true &&
          decodedResponse['data'] != null) {
        return decodedResponse['data'];
      } else {
        log(
          "Image upload failed: ${decodedResponse['message'] ?? 'Unknown error'}",
        );

        return null;
      }
    } catch (e) {
      log("Error uploading image: $e");
      return null;
    } finally {
      isSending.value = false; // Hide loading indicator
    }
  }

  Future<void> sendMessage({
    required String message,
    required String reciverId,
    String? image,
  }) async {
    // Allow sending if either message or image is present

    try {
      String? fileUrl;
      if (selectedImage.value.isNotEmpty) {
        fileUrl = await uploadImage(selectedImage.value);
        if (fileUrl == null) {
          log("Failed to upload image, aborting send");
          return;
        }
      }

      final Map<String, dynamic> messageBody = {
        "type": "sendMessage",
        "chatroomId": roomId.value,
        "senderId": AuthService.userID,
        "receiverId": reciverId,
        "content": message,
        "file": fileUrl ?? "",
      };

      log("Sending message: $messageBody");
      socketClient.sendMessage(messageBody);
      textController.clear();
      selectedImage.value = "";
      showSendbox();
    } catch (e) {
      log("Error sending message: $e");
    }
  }

  // Message status change
  void viewMessage() {
    log("View Message Called");
    String id = AuthService.userID ?? "";
    socketClient.viewMessage(roomId.value, id);
  }

  void updateMessageStatus(int index, String status) {
    if (index >= 0 && index < messages.length) {
      messages[index]['sentStatus'] = status;
      messages.refresh();
    }
  }

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImage.value = image.path;
      showSendbox();
    }
  }

  void _handleIncomingMessage(String rawMessage) {
    try {
      final decodedMessage = jsonDecode(rawMessage);
      log("Decoded WebSocket Message: $decodedMessage");

      final String? type = decodedMessage['type'];

      if (type == null) {
        log("Invalid message: missing type");
        return;
      }

      if (type == 'loadMessages') {
        final conversation = decodedMessage['conversation'];
        if (conversation != null && conversation['id'] != null) {
          roomId.value = conversation['id'];
          log("Loaded conversation ID: ${conversation['id']}");
          messages.clear();

          final List<dynamic> msgList = conversation['messages'] ?? [];

          for (var msg in msgList) {
            _addMessage(
              messageId: msg['id'] ?? '',
              content: msg['content'] ?? '',
              senderId: msg['senderId'] ?? '',
              conversationId: msg['conversationId'] ?? '',
              isRead: msg['isRead'] ?? false,
              updatedAt: msg['updatedAt'] ?? '',
              fileUrl: msg['file'] ?? '',
            );
          }
        }
      } else if (type == 'receiveMessage' || type == 'messageSent') {
        final message = decodedMessage['message'];
        if (message != null) {
          _addMessage(
            messageId: message['id'] ?? '',
            content: message['content'] ?? '',
            senderId: message['senderId'] ?? '',
            conversationId: message['conversationId'] ?? '',
            isRead: message['isRead'] ?? false,
            updatedAt: message['updatedAt'] ?? '',
            fileUrl: message['file'] ?? '',
          );
        }
      } else {
        log("Unhandled message type: $type");
      }
    } catch (e, stack) {
      log("Error handling message: $e");
      log("StackTrace: $stack");
    }
  }

  void _addMessage({
    required String messageId,
    required String content,
    required String senderId,
    required String conversationId,
    required bool isRead,
    required String updatedAt,
    required String fileUrl,
  }) {
    final isDuplicate = messages.any((msg) => msg['id'] == messageId);
    if (isDuplicate) {
      debugPrint("Duplicate message ignored: $messageId from $senderId");
      return;
    }

    messages.add({
      'id': messageId,
      'content': content,
      'senderId': senderId,
      'conversationId': conversationId,
      'isRead': isRead,
      'updatedAt': updatedAt,
      'file': fileUrl,
    });

    debugPrint("Added message: $messageId | from: $senderId | file: $fileUrl");
  }
}
