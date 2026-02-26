import 'dart:convert';
import 'package:dichvukhanghang/models/login_model.dart';
import 'package:dichvukhanghang/services/route.dart';
import 'package:http/http.dart' as http;


class LoginService {
    static Future<LoginModel> loginApi(user,pass) async {
    LoginModel datalogin = LoginModel();

    try {
      var url = Uri.parse(ApiRoutes.baseUrl + ApiRoutes.loginRoute);

      Map<String,String> body = {
        'username': user,
        'password': pass,
        'ipLogin': '1.1.1.1',
        'apiKey':ApiRoutes.apikey,
      };
      print(jsonEncode(body));
      Map<String,String>  headers = {'Content-Type': 'application/json'};

      var response = await http.post(
        url,
        body: jsonEncode(body),
        headers: headers,
      );
      print('Response status: ');
      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if(response.statusCode ==200){
        print(response.body);
        final json = jsonDecode(response.body);
        datalogin = LoginModel.fromJson(json);
      }
    } catch (error) {
      print(error);
    }
    return datalogin;
  }
}
