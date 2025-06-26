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
  num? distanceKm; // Changed from int? to num?
  String? brandName;
  String? sellerName;
  String? sellerId;
  String? sellerImage;
  bool? isSameBrand;
  String? offerDetail;
  num? sellerAvgRating; // Changed from double? to num?

  Data({
    this.distanceKm,
    this.brandName,
    this.sellerName,
    this.sellerId,
    this.sellerImage,
    this.isSameBrand,
    this.offerDetail,
    this.sellerAvgRating,
  });

  Data.fromJson(Map<String, dynamic> json) {
    distanceKm = json['distanceKm']; // num? handles both int and double
    brandName = json['brandName'];
    sellerName = json['sellerName'];
    sellerId = json['sellerId'];
    sellerImage = json['sellerImage'];
    isSameBrand = json['isSameBrand'];
    offerDetail = json['offerDetail'];
    sellerAvgRating =
        json['sellerAvgRating']; // num? handles both int and double
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['distanceKm'] = distanceKm;
    data['brandName'] = brandName;
    data['sellerName'] = sellerName;
    data['sellerId'] = sellerId;
    data['sellerImage'] = sellerImage;
    data['isSameBrand'] = isSameBrand;
    data['offerDetail'] = offerDetail;
    data['sellerAvgRating'] = sellerAvgRating;
    return data;
  }
}
