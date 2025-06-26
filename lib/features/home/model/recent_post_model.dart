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
  String? brandName;
  String? name;
  String? address;
  String? category;
  String? description;
  List<String>? images;

  Data({
    this.id,
    this.brandName,
    this.name,
    this.address,
    this.category,
    this.description,
    this.images,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    brandName = json['brandName'];
    name = json['name'];
    address = json['address'];
    category = json['category'];
    description = json['description'];
    images = json['images'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['brandName'] = brandName;
    data['name'] = name;
    data['address'] = address;
    data['category'] = category;
    data['description'] = description;
    data['images'] = images;
    return data;
  }
}
