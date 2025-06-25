class SellerReviewModel {
  bool? success;
  int? statusCode;
  String? message;
  Data? data;
  SellerReviewModel({this.success, this.statusCode, this.message, this.data});

  SellerReviewModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = Data.fromJson(json['data']);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['statusCode'] = statusCode;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? id;
  String? sellerName;
  String? image;

  Data({this.id, this.sellerName, this.image});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sellerName = json['sellerName'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['sellerName'] = sellerName;
    data['image'] = image;
    return data;
  }
}
