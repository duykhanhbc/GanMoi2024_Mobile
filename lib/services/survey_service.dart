
import 'dart:convert';
import 'dart:io';

import 'package:dichvucapnuoc/models/getmaxbookcode_model.dart';
import 'package:dichvucapnuoc/models/response_model.dart';
import 'package:dichvucapnuoc/models/survey_model.dart';
import 'package:dichvucapnuoc/models/dma_model.dart';
import 'package:http/http.dart' as http;

import 'package:shared_preferences/shared_preferences.dart';
import '../constants/constant.dart';
import 'api_service.dart';

class SurveyService{

  Future<ResponseModel> acceptSurvey({required SurveyModel model}) async{
    final SharedPreferences prefs = await SharedPreferences.getInstance(); 
    final String? accessToken = prefs.getString(Constant.accessToken);
     final String? refreshToken = prefs.getString(Constant.refreshToken);
    ResponseModel res = ResponseModel(
      error: true,
      message: "",
    );
    var headers = {
      "Accept": "application/json, text/plain, */*",
      'Content-Type': 'multipart/form-data',
      'Authorization': 'Bearer ${accessToken!}',
      'x-api-key': ApiService.apiRoute.apikey,
    
    };
    try {
      var url = Uri.parse(ApiService.baseUrl + ApiService.apiRoute.putSurvey +model.contract_uuid!);
        print(url);
       
      var request =  http.MultipartRequest('PUT', url);
    request.headers.addAll(headers);
    if(model.contract_is_trouble==true){
      request.fields["contract_uuid"] = model.contract_uuid!;
      request.fields["contract_is_trouble"] = model.contract_is_trouble!.toString();
      request.fields["contract_trouble_reason"] = model.contract_trouble_reason!;
      request.fields["page_assigned_trouble_dept"] = "1";
      request.fields["confirm_person"] = model.confirm_person!;
      request.fields["confirm_person_department"] = model.confirm_person_department!;
      request.fields["tracking_number"] = "2";
    }else {
      request.fields["dma_code"] = model.dma_code!;
      request.fields["page_survey_note"] = model.page_survey_note??"";
      request.fields["contract_fee_value"] = model.contract_fee_value!;
      request.fields["street_texture_value"] = model.street_texture_value!;
      request.fields["street_texture_digging_value"] =
      model.street_texture_digging_value!;
      request.fields["street_frontage_value"] = model.street_frontage_value!;

      request.fields["default_pipe_value"] = model.default_pipe_value!;
      if(model.default_pipe_value =="true"){
        request.fields["pipe_type_value"] = model.pipe_type_value!;

      }else{
        request.fields["pipe_type_value"] = "";
      }

      request.fields["no_need_permission"] = model.no_need_permission!.toString();
      request.fields["material_information"] = model.material_information!;
      request.fields["longitude"] = model.longitude!.toString();
      request.fields["latitude"] = model.latitude!.toString();

      request.fields["contract_uuid"] = model.contract_uuid!;
      request.fields["confirm_person"] = model.confirm_person!;
      request.fields["confirm_person_department"] = model.confirm_person_department!;
      request.fields["tracking_number"] = "2";
      request.fields["book_code"] = model.book_code.toString();
    }
 //   request.fields["page_survey_distance"] =model.page_survey_distance!;

    model.files?.forEach((file){
       var multiport =  http.MultipartFile(
          "multiple",
           File(file.path).readAsBytes().asStream(),
           File(file.path).lengthSync(),
           filename: file.path.split("/").last
       );
       request.files.add(multiport);
     });


    var response = await request.send();
    if(response.statusCode ==200){
      final respStr = await response.stream.bytesToString();

      final json = jsonDecode(respStr);
      res = ResponseModel.fromJson(json);
    }else if( response.statusCode ==403 || response.statusCode ==401){
      res.error = true;
      res.message ="forbidden";
    }
    } catch (error) {
      print(error);
    }
    return res;
  }

  static Future<GetMaxBookCodeModel> getMaxBookCode(String nextBookCode) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? accessToken = prefs.getString(Constant.accessToken);
    final String? refreshToken = prefs.getString(Constant.refreshToken);

    GetMaxBookCodeModel res = GetMaxBookCodeModel();
    var headers = {'Content-Type': 'application/json',
      'Authorization': 'Bearer ${accessToken!}',
      'x-api-key': 'Bearer ${ApiService.apiRoute.apikey}'
    };
    print(ApiService.baseUrl + ApiService.apiRoute.getMaxBooCode+nextBookCode);
    try {
      var url = Uri.parse(ApiService.baseUrl + ApiService.apiRoute.getMaxBooCode+nextBookCode);

      http.Response response = await http.get(
          url,
          headers: headers
      );
      if(response.statusCode ==200){
        final json = jsonDecode(response.body);
        res = GetMaxBookCodeModel.fromJson(json);
      }
    } catch (error) {
    }
    return res;
  }
  Future<ResponseModel> sendFileGis({required String contract_uuid,required File file}) async{

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? accessToken = prefs.getString(Constant.accessToken);
    final String? refreshToken = prefs.getString(Constant.refreshToken);
    ResponseModel res = ResponseModel(
      error: true,
      message: "",
    );
    var headers = {
      "Accept": "application/json, text/plain, */*",
      'Content-Type': 'multipart/form-data',
      'Authorization': 'Bearer ${accessToken!}',
      'x-api-key': ApiService.apiRoute.apikey,

    };
    try {
      var url = Uri.parse(ApiService.baseUrl + ApiService.apiRoute.sendFileGis +contract_uuid!);
      print(url);

      var request =  http.MultipartRequest('POST', url);
      request.headers.addAll(headers);
      request.fields["contract_uuid"] =contract_uuid;
        var multiport =  http.MultipartFile(
            "multiple",
            File(file.path).readAsBytes().asStream(),
            File(file.path).lengthSync(),
            filename: file.path.split("/").last
        );
        request.files.add(multiport);
      var response = await request.send();
      if(response.statusCode ==200){

        final respStr = await response.stream.bytesToString();

        final json = jsonDecode(respStr);
        res = ResponseModel.fromJson(json);
      }else if( response.statusCode ==403){
        res.error = true;
        res.message ="forbidden";
      }
    } catch (error) {
      print(error);
    }
    return res;
  }

  static Future<List<DmaModel>> getListDMAByUser(String fullName) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? accessToken = prefs.getString(Constant.accessToken);

    List<DmaModel> result = [];
    var headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${accessToken!}',
      'x-api-key': ApiService.apiRoute.apikey,
    };

    try {
      var url = Uri.parse(
        ApiService.baseUrl + ApiService.apiRoute.getListDMAByUser,
      ).replace(queryParameters: {'full_name': fullName});

      http.Response response = await http.get(url, headers: headers);
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        if (json['error'] == false) {
          result = (json['data'] as List)
              .map((item) => DmaModel.fromJson(item))
              .toList();
        }
      }
    } catch (error) {
      print(error);
    }
    return result;
  }
}