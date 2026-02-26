import 'dart:convert';
import 'dart:io';

import 'package:dichvucapnuoc/constants/constant.dart';
import 'package:dichvucapnuoc/models/datatableworking_model.dart';
import 'package:dichvucapnuoc/models/materialworking_model.dart';
import 'package:dichvucapnuoc/models/response_model.dart';
import 'package:dichvucapnuoc/models/supervisor_model.dart';
import 'package:dichvucapnuoc/models/working_model.dart';
import 'package:dichvucapnuoc/services/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class WorkingService {
  static Future<ResponseModel> acceptWorkingReport(
      List<DataTableWorking> nghiemthu_dao_duong,
      List<DataTableWorking> nghiemthu_tai_lap,
      List<MaterialWorkingModel> nghiemthu_lap_dat,
      String id) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? accessToken = prefs.getString(Constant.accessToken);
    final String? refreshToken = prefs.getString(Constant.refreshToken);

    ResponseModel res = ResponseModel(
      error: true,
      message: "",
    );
    var headers = {
      "Accept": "application/json, text/plain, */*",
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${accessToken!}',
      'x-api-key': ApiService.apiRoute.apikey,

    };
    try {
      var url = Uri.parse(ApiService.baseUrl + ApiService.apiRoute.getContractFull +id+"/settlement");
      print(url);

      var request =  http.MultipartRequest('PUT', url);
      request.headers.addAll(headers);
     ReportWorkingModel req = ReportWorkingModel(
       nghiemthuDaoDuong: nghiemthu_dao_duong,
       nghiemthuTaiLap: nghiemthu_tai_lap,
       nghiemthuLapDat: nghiemthu_lap_dat
     );




      var body = jsonEncode(req);

      http.Response response = await http.put(
          url,
          headers: headers,
          body:body
      );
      print(response.statusCode);
      if(response.statusCode ==200){
        print(response.body);
        final json = jsonDecode(response.body);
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
  static Future<ResponseModel> acceptWorking(WorkingModel model,List<File> listFile, String id) async {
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
      var url = Uri.parse(ApiService.baseUrl + ApiService.apiRoute.acceptWorking +id);
      print(url);

      var request =  http.MultipartRequest('PUT', url);
      request.headers.addAll(headers);
      var body = jsonEncode(model);

      if(model.contractIsTrouble ==true){
        request.fields["contract_is_trouble"] = model.contractIsTrouble!.toString();
        request.fields["contract_trouble_reason"] = model.contractTroubleReason!.toString();
      }else {
        request.fields["location_clock"] = model.locationClock!;
        request.fields["updateConstructionInfo"] =
            model.updateConstructionInfo!.toString();
      }
      request.fields["contract_uuid"] =model.contractUuid!;
      request.fields["confirm_person"] =model.confirmPerson!;
      request.fields["confirm_person_department"] =model.confirmPersonDepartment!;
      request.fields["tracking_number"] =model.trackingNumber!.toString();
      listFile?.forEach((file){
        var multiport =  http.MultipartFile(
            "multiple",
            file.readAsBytes().asStream(),
            file.lengthSync(),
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
}