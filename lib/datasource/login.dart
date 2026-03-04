import 'dart:convert';
import 'package:http/http.dart' as http;
// import 'package:test_login/model/login_req_model.dart'; // You don't actually need this here unless you are passing the model as a parameter
import 'package:test_login/model/auth/login_res_model.dart';

// FIX: Changed Future<LoginReqModel, LoginResModel> to Future<LoginResModel>
Future<LoginResModel> fetchLogin(String username, String password) async {
  final response = await http.post(
    Uri.parse('https://dummyjson.com/auth/login'),
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String, dynamic>{
      'username': username,
      'password': password,
      'expiresInMins': 30,
    }),
  );

  if (response.statusCode == 200) {
    return LoginResModel.fromJson(json.decode(response.body));
  } else {
    // It's good practice to print or log the response body to know why it failed
    throw Exception('Failed to load login: ${response.body}');
  }
}
