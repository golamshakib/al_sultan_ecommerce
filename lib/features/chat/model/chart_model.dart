class ChartModel {
  bool? success;
  int? statusCode;
  String? message;
  List<Data>? data;

  ChartModel({this.success, this.statusCode, this.message, this.data});

  ChartModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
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
  String? conversationId;
  User? user;
  String? lastMessage;
  String? lastMessageDate;

  Data({
    this.conversationId,
    this.user,
    this.lastMessage,
    this.lastMessageDate,
  });

  Data.fromJson(Map<String, dynamic> json) {
    conversationId = json['conversationId'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    lastMessage = json['lastMessage'];
    lastMessageDate = json['lastMessageDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['conversationId'] = conversationId;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['lastMessage'] = lastMessage;
    data['lastMessageDate'] = lastMessageDate;
    return data;
  }
}

class User {
  String? id;
  String? name;
  String? image;
  String? email;

  User({this.id, this.name, this.image, this.email});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['image'] = image;
    data['email'] = email;
    return data;
  }
}
