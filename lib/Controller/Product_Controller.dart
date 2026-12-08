import 'package:dio/dio.dart';
import 'package:my_app/Model/Product_Model.dart';

class ProductController {
  static var dio = Dio();

  static Future<List<ProductModel>> getAllProducts() async {
    Response response = await dio.get("https://fakestoreapi.com/products");

    return (response.data as List).map((value) {
      ProductModel result = ProductModel.fromJson(value);
      return result;
    }).toList();
  }

  static Future<List<ProductModel>> getProductsByCategory(
    String nameCategory,
  ) async {
    Response response = await dio.get(
      "https://fakestoreapi.com/products/category/$nameCategory",
    );
    return (response.data as List).map((value) {
      return ProductModel.fromJson(value);
    }).toList();
  }

  static Future<ProductModel> getASingleProduct(int id) async {
    Response response = await Dio().get(
      "https://fakestoreapi.com/products/$id",
    );
    ProductModel result = ProductModel.fromJson(response.data);
    return result;
  }

  static Future<List<ProductModel?>> getProductsByRating(int rate) async {
    List<ProductModel> list = await ProductController.getAllProducts();
    return list.map((ProductModel value) {
      if (value.rating!.rate! <= rate) {
        return value;
      }
    }).toList();
  }

  static Future<List<ProductModel?>> getProductsByPrice(double price) async {
    List<ProductModel> list = await ProductController.getAllProducts();
    return list.map((ProductModel value) {
      if (value.price as double <= price) {
        return value;
      }
    }).toList();
  }
}
