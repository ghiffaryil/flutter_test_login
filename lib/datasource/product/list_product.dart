import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:test_login/model/product/list_product_res_model.dart';

Future<ListProductResponseModel> fetchListProduct() async {
  final response = await http.get(
    Uri.parse('https://dummyjson.com/products'),
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    },
  );

  print(response.body); // Debugging line to see the response body

  if (response.statusCode == 200) {
    return ListProductResponseModel.fromJson(json.decode(response.body));
  } else {
    // It's good practice to print or log the response body to know why it failed
    throw Exception('Failed to load list product: ${response.body}');
  }
}
