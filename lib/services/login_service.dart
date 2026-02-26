import 'dart:convert';
import 'package:dichvucapnuoc/models/login_model.dart';
import 'package:dichvucapnuoc/services/api_service.dart';
import 'package:http/http.dart' as http;



class LoginService {
  static Future<LoginModel> loginApi(user,pass) async {
    LoginModel datalogin = LoginModel();
  
    try {
      var url = Uri.parse(ApiService.baseUrl + ApiService.apiRoute.login);
   print(url);
      Map<String,String> body = {
        'username': user,
        'password': pass,
        'ipLogin': '1.1.1.1',
        'apiKey':ApiService.apiRoute.apikey,  
      };
        print(jsonEncode(body));
          Map<String,String>  headers = {'Content-Type': 'application/json'};
         
      var response = await http.post(
        url,
        body: jsonEncode(body),
        headers: headers,
      );

        
      if(response.statusCode ==200){
       // print(response.body);
        final json = jsonDecode(response.body);
        datalogin = LoginModel.fromJson(json);

      }
    } catch (error) {
      print(error);
    }
    return datalogin;
  }
}
