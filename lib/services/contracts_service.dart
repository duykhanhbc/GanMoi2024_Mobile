import 'dart:convert';

import 'package:dichvucapnuoc/constants/constant.dart';
import 'package:dichvucapnuoc/models/contract_model.dart';
import 'package:dichvucapnuoc/models/fullcontract_model.dart';
import 'package:dichvucapnuoc/services/api_service.dart';
import 'package:http/http.dart' as http;

import 'package:shared_preferences/shared_preferences.dart';
class ContractsService {
  static Future<ContractsModel> getContractsSurvey() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance(); 
    final String? accessToken = prefs.getString(Constant.accessToken);
     final String? refreshToken = prefs.getString(Constant.refreshToken);
    ContractsModel contracts = ContractsModel();
    var headers = {'Content-Type': 'application/json',
    'Authorization': 'Bearer ${accessToken!}',
    'x-api-key': 'Bearer ${ApiService.apiRoute.apikey}'
    };
   
    try {
      var url = Uri.parse(ApiService.baseUrl + ApiService.apiRoute.getContractSurvey);
      
      http.Response response = await http.get(
        url,
        headers: headers
      );

      if(response.statusCode ==200){
        
        final json = jsonDecode(response.body);
        contracts = ContractsModel.fromJson(json);
      }else if( response.statusCode ==403 || response.statusCode ==401){
        contracts.error = true;
        contracts.message ="forbidden";
      }
    } catch (error) {
    }
    return contracts;
  }
  static Future<ContractsModel> getContractsWorking() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance(); 
    final String? accessToken = prefs.getString(Constant.accessToken);
     final String? refreshToken = prefs.getString(Constant.refreshToken);
    ContractsModel contracts = ContractsModel();
    var headers = {'Content-Type': 'application/json',
    'Authorization': 'Bearer ${accessToken!}',
    'x-api-key': 'Bearer ${ApiService.apiRoute.apikey}'
    };
   
    try {
      var url = Uri.parse(ApiService.baseUrl + ApiService.apiRoute.getContractWorking);
      
      http.Response response = await http.get(
        url,
        headers: headers
      );
      if(response.statusCode ==200){
        
        final json = jsonDecode(response.body);
        contracts = ContractsModel.fromJson(json);
      }else if( response.statusCode ==403 || response.statusCode ==401){
        contracts.error = true;
        contracts.message ="forbidden";
      }
    } catch (error) {
    }
    return contracts;
  }
   static Future<ContractsModel> getContractsSuppervisor() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance(); 
    final String? accessToken = prefs.getString(Constant.accessToken);
     final String? refreshToken = prefs.getString(Constant.refreshToken);
    ContractsModel contracts = ContractsModel();
    var headers = {'Content-Type': 'application/json',
    'Authorization': 'Bearer ${accessToken!}',
    'x-api-key': 'Bearer ${ApiService.apiRoute.apikey}'
    };
   
    try {
      var url = Uri.parse(ApiService.baseUrl + ApiService.apiRoute.getContractSuppervisor);
      
      http.Response response = await http.get(
        url,
        headers: headers
      );
      if(response.statusCode ==200){
        
        final json = jsonDecode(response.body);
        contracts = ContractsModel.fromJson(json);
      }else if( response.statusCode ==403 || response.statusCode ==401){
        contracts.error = true;
        contracts.message ="forbidden";
      }
    } catch (error) {
    }
    return contracts;
  }
   static Future<FullContractModel> getContractsFull(String id) async {
    print(id);
    final SharedPreferences prefs = await SharedPreferences.getInstance(); 
    final String? accessToken = prefs.getString(Constant.accessToken);
     final String? refreshToken = prefs.getString(Constant.refreshToken);
    FullContractModel contracts  = FullContractModel(data: null,error: true,message: "");
    var headers = {'Content-Type': 'application/json',
    'Authorization': 'Bearer ${accessToken!}',
    'x-api-key': 'Bearer ${ApiService.apiRoute.apikey}'
    };
   
    try {
      var url = Uri.parse(ApiService.baseUrl + ApiService.apiRoute.getContractFull+ id);
       //print(url);
      http.Response response = await http.get(
        url,
        headers: headers
      );
      if(response.statusCode ==200){
        
        final json = jsonDecode(response.body);
           // print(json.toString());
        contracts = FullContractModel.fromJson(json);
        //print(contracts.data!.pipeSizeValue);

      }else if( response.statusCode ==403 || response.statusCode ==401){
        contracts.error = true;
        contracts.message ="forbidden";
      }
    } catch (error) {
      print(error);
    }
    return contracts;
  }
}