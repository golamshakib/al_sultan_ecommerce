class RecentPostModel {
  bool? success;
  int? statusCode;
  String? message;
  List<Data>? data;

  RecentPostModel({this.success, this.statusCode, this.message, this.data});

  RecentPostModel.fromJson(Map<String, dynamic> json) {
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
  String? productName;
  String? location;
  String? image;
  String? brand;

  Data({this.id, this.productName, this.location, this.image, this.brand});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productName = json['productName'];
    location = json['location'];
    image = json['image'];
    brand = json['brand'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['productName'] = productName;
    data['location'] = location;
    data['image'] = image;
    data['brand'] = brand;
    return data;
  }
}
