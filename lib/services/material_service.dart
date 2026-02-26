import 'dart:convert';
import 'package:dichvucapnuoc/constants/constant.dart';
import 'package:dichvucapnuoc/models/material_model.dart';
import 'package:dichvucapnuoc/screen/login/login_screen.dart';
import 'package:dichvucapnuoc/services/api_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';



class MaterialService {
  static Future<MaterialModel> getFullMaterial() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? accessToken = prefs.getString(Constant.accessToken);
    final String? refreshToken = prefs.getString(Constant.refreshToken);
    
    MaterialModel products = MaterialModel();
    var headers = {'Content-Type': 'application/json',
      'Authorization': 'Bearer ${accessToken!}',
      'x-api-key': 'Bearer ${ApiService.apiRoute.apikey}'
    };
  print(ApiService.baseUrl + ApiService.apiRoute.getProductFull);
    try {
      var url = Uri.parse(ApiService.baseUrl + ApiService.apiRoute.getProductFull);

      http.Response response = await http.get(
          url,
          headers: headers
      );
      if(response.statusCode ==200) {
        final json = jsonDecode(response.body);
        products = MaterialModel.fromJson(json);
      }else if(response.statusCode ==400 ||
            response.statusCode ==401 ||
            response.statusCode ==402||
            response.statusCode ==403){
        products.error = true;
        products.message ="forbidden";


      }
    } catch (error) {
    }
    return products;
  }
}
