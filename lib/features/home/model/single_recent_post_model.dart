class SingleRecentPostModel {
  bool? success;
  int? statusCode;
  String? message;
  Datum? data;

  SingleRecentPostModel({
    this.success,
    this.statusCode,
    this.message,
    this.data,
  });

  SingleRecentPostModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    message = json['message'];
    data = json['data'] != null ? Datum.fromJson(json['data']) : null;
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

class Datum {
  String? id;
  String? buyerName;
  String? productName;
  String? brand;
  String? category;
  String? address;
  String? description;
  int? comment;
  List<String>? image;
  bool? isComment;

  Datum({
    this.id,
    this.buyerName,
    this.productName,
    this.brand,
    this.category,
    this.address,
    this.description,
    this.image,
    this.comment,
    this.isComment,
  });

  Datum.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    buyerName = json['buyerName'];
    productName = json['productName'];
    brand = json['brand'];
    category = json['category'];
    address = json['address'];
    description = json['description'];
    description = json['description'];
    comment = json['comment'];
    image = json['image'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['buyerName'] = buyerName;
    data['productName'] = productName;
    data['brand'] = brand;
    data['category'] = category;
    data['address'] = address;
    data['description'] = description;
    data['isComment'] = isComment;
    data['comment'] = comment;
    data['image'] = image;
    return data;
  }
}
