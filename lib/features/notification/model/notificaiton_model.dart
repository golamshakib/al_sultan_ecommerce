class NotificationModel {
  bool? success;
  int? statusCode;
  String? message;
  List<Data>? data;

  NotificationModel({this.success, this.statusCode, this.message, this.data});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add( Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['statusCode'] = statusCode;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? id;
  String? title;
  String? body;
  String? senderId;
  String? createdAt;
  String? goTo;
  String? type;
  bool? isRead;

  Data({
    this.id,
    this.title,
    this.body,
    this.senderId,
    this.createdAt,
    this.goTo,
    this.type,
    this.isRead,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    body = json['body'];
    senderId = json['senderId'];
    createdAt = json['createdAt'];
    goTo = json['goTo'];
    type = json['type'];
    isRead = json['isRead'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['body'] = body;
    data['senderId'] = senderId;
    data['createdAt'] = createdAt;
    data['goTo'] = goTo;
    data['type'] = type;
    data['isRead'] = isRead;
    return data;
  }
}
