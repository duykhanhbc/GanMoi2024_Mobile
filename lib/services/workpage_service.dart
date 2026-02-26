import 'dart:convert';

import 'package:dichvucapnuoc/constants/constant.dart';
import 'package:dichvucapnuoc/models/workpage_model.dart';
import 'package:dichvucapnuoc/services/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class WorkpageService {
  static Future<WorkpageModel> getContractWorkpage(String id) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? accessToken = prefs.getString(Constant.accessToken);
    final String? refreshToken = prefs.getString(Constant.refreshToken);

    WorkpageModel res = WorkpageModel();
    var headers = {'Content-Type': 'application/json',
      'Authorization': 'Bearer ${accessToken!}',
      'x-api-key': 'Bearer ${ApiService.apiRoute.apikey}'
    };

    try {
      var url = Uri.parse(ApiService.baseUrl + ApiService.apiRoute.getWorkpageContract +id);
      print(url);
      http.Response response = await http.get(
          url,
          headers: headers
      );
      if(response.statusCode ==200){
       // print(response.body);
        final json = jsonDecode(response.body);
        res = WorkpageModel.fromJson(json);

      }else if( response.statusCode ==403 || response.statusCode ==401){
        res.error = true;
        res.message ="forbidden";
      }
    } catch (error) {
    }
    return res;
  }
  static Future<WorkpageModel> acceptContractWorkpage(DataWorkPage model, String id) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? accessToken = prefs.getString(Constant.accessToken);
    final String? refreshToken = prefs.getString(Constant.refreshToken);

    WorkpageModel res = WorkpageModel();
    var headers = {'Content-Type': 'application/json',
      'Authorization': 'Bearer ${accessToken!}',
      'x-api-key': 'Bearer ${ApiService.apiRoute.apikey}'
    };
    var body = jsonEncode(model);
    try {
      var url = Uri.parse(ApiService.baseUrl + ApiService.apiRoute.getWorkpageContract +id+"/save");
      print(url);
      http.Response response = await http.post(
          url,
          headers: headers,
          body:body
      );
      if(response.statusCode ==200){
      //  print(response.body);
        final json = jsonDecode(response.body);
        res = WorkpageModel.fromJson(json);

      }else if( response.statusCode ==403 || response.statusCode ==401){
        res.error = true;
        res.message ="forbidden";
      }
    } catch (error) {
    }
    return res;
  }
}