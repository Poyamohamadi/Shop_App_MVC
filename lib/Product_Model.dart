class ProductModel {
  int? id;
  String? title;
  double? price;
  String? description;
  String? category;
  String? image;
  Rating? rating;
  ProductModel({
    this.id,
    this.title,
    this.price,
    this.description,
    this.category,
    this.image,
    this.rating,
  });
  ProductModel.fromJson(Map<String, dynamic> json) {
    id = json["id"] as int;
    title = json["title"];
    price = (json["price"] as num).toDouble();
    description = json["description"];
    category = json["category"];
    image = json["image"];
    rating = json["rating"] == null ? null : Rating.fromJson(json["rating"]);
  }
  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["title"] = title;
    data["price"] = price;
    data["description"] = description;
    data["category"] = category;
    data["image"] = image;
    if (rating != null) {
      data["rating"] = rating!.toJson();
    }
    return data;
  }
}

class Rating {
  double? rate;
  int? count;
  Rating({this.rate, this.count});
  Rating.fromJson(Map<String, dynamic> json) {
    rate = (json["rate"] as num).toDouble();
    count = json["count"] as int;
  }
  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = <String, dynamic>{};
    data["rate"] = rate;
    data["count"] = count;
    return data;
  }
}
