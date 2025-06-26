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
  String? sellerName;
  String? sellerId;
  String? sellerImage;
  String? shopName;
  String? address;

  Data({
    this.sellerName,
    this.sellerId,
    this.sellerImage,
    this.shopName,
    this.address,
  });

  Data.fromJson(Map<String, dynamic> json) {
    sellerName = json['sellerName'];
    sellerId = json['sellerId'];
    sellerImage = json['sellerImage'];
    shopName = json['shopName'];
    address = json['address'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sellerName'] = sellerName;
    data['sellerId'] = sellerId;
    data['sellerImage'] = sellerImage;
    data['shopName'] = shopName;
    data['address'] = address;
    return data;
  }
}
