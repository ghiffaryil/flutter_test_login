import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:test_login/model/product/one_product_res_model.dart';

Future<OneProductResponseModel> fetchGetOneProduct(int getIdProduct) async {
  final response = await http.get(
    Uri.parse('https://dummyjson.com/products/$getIdProduct'),
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    },
  );

  log(response.body);

  if (response.statusCode == 200) {
    return OneProductResponseModel.fromJson(json.decode(response.body));
  } else {
    // It's good practice to print or log the response body to know why it failed
    throw Exception('Failed to load list product: ${response.body}');
  }
}
