class SellerDetailsModel {
  bool? success;
  int? statusCode;
  String? message;
  List<Data>? data;

  SellerDetailsModel({this.success, this.statusCode, this.message, this.data});

  SellerDetailsModel.fromJson(Map<String, dynamic> json) {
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
  String? sellerName;
  String? location;
  String? image;
  String? shopName;

  Data({this.id, this.sellerName, this.location, this.image, this.shopName});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sellerName = json['sellerName'];
    location = json['location'];
    image = json['image'];
    shopName = json['shopName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['sellerName'] = sellerName;
    data['location'] = location;
    data['image'] = image;
    data['shopName'] = shopName;
    return data;
  }
}
