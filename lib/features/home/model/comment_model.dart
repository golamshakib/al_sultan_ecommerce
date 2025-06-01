class CommentModel {
  bool? success;
  int? statusCode;
  String? message;
  List<Data>? data;

  CommentModel({this.success, this.statusCode, this.message, this.data});

  CommentModel.fromJson(Map<String, dynamic> json) {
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
  String? id;
  String? userId;
  String? name;
  String? title;
  int? distance;
  String? brand;
  String? comment;
  bool? sameBrand;

  Data({
    this.id,
    this.userId,
    this.name,
    this.title,
    this.distance,
    this.brand,
    this.comment,
    this.sameBrand,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    name = json['name'];
    title = json['title'];
    distance = json['distance'];
    brand = json['brand'];
    comment = json['comment'];
    sameBrand = json['sameBrand'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['userId'] = userId;
    data['name'] = name;
    data['title'] = title;
    data['distance'] = distance;
    data['brand'] = brand;
    data['comment'] = comment;
    data['sameBrand'] = sameBrand;
    return data;
  }
}
