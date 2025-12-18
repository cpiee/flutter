import 'package:dio/dio.dart';
import 'package:testt/model/product.dart';

class API {
  Future<List<Product>> getAllProduct() async {
    Dio dio = Dio();
    List<Product> ls = [];

    try {
      Response response = await dio.get('https://fakestoreapi.com/products');

      if (response.statusCode == 200) {

        List product = response.data;

        ls = product.map((x) => Product.fromJson(x)).toList();
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Exception: $e");
    }

    return ls;
  }
}

var test_api = API();
