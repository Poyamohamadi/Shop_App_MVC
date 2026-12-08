class OrderModel {
  int? id;
  int? userId;
  DateTime? date;
  List<OrderProduct>? products;
  int? v;

  OrderModel({this.id, this.userId, this.date, this.products, this.v});

  OrderModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    date = json['date'] != null ? DateTime.tryParse(json['date']) : null;
    if (json['products'] != null) {
      products = <OrderProduct>[];
      json['products'].forEach((element) {
        products!.add(OrderProduct.fromJson(element));
      });
    }
    v = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['userId'] = userId;
    data['date'] = date?.toIso8601String();
    if (products != null) {
      data['products'] = products!.map((e) => e.toJson()).toList();
    }
    data['__v'] = v;
    return data;
  }
}

class OrderProduct {
  int? productId;
  int? quantity;

  OrderProduct({this.productId, this.quantity});

  OrderProduct.fromJson(Map<String, dynamic> json) {
    productId = json['productId'];
    quantity = json['quantity'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['productId'] = productId;
    data['quantity'] = quantity;
    return data;
  }
}
