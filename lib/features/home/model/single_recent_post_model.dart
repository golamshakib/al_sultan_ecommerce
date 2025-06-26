class SingleRecentPostModel {
  bool? success;
  int? statusCode;
  String? message;
  Data? data;

  SingleRecentPostModel(
      {this.success, this.statusCode, this.message, this.data});

  SingleRecentPostModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    statusCode = json['statusCode'];
    message = json['message'];
    data = json['data'] != null ?  Data.fromJson(json['data']) : null;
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
  String? brandName;
  String? name;
  String? address;
  String? category;
  List<String>? images;
  String? description;
  Buyer? buyer;
  int? numberOfOffers;
  bool? isComment;

  Data(
      {this.id,
      this.brandName,
      this.name,
      this.address,
      this.category,
      this.images,
      this.description,
      this.buyer,
      this.numberOfOffers,
      this.isComment});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    brandName = json['brandName'];
    name = json['name'];
    address = json['address'];
    category = json['category'];
    images = json['images'].cast<String>();
    description = json['description'];
    buyer = json['buyer'] != null ?  Buyer.fromJson(json['buyer']) : null;
    numberOfOffers = json['numberOfOffers'];
    isComment = json['isComment'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['brandName'] = brandName;
    data['name'] = name;
    data['address'] = address;
    data['category'] = category;
    data['images'] = images;
    data['description'] = description;
    if (buyer != null) {
      data['buyer'] = buyer!.toJson();
    }
    data['numberOfOffers'] = numberOfOffers;
    data['isComment'] = isComment;
    return data;
  }
}

class Buyer {
  String? id;
  String? name;

  Buyer({this.id, this.name});

  Buyer.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    return data;
  }
}
