import 'dart:convert';
import 'dart:io';

import 'package:dichvucapnuoc/constants/constant.dart';
import 'package:dichvucapnuoc/controls/working_controller.dart';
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
      List<DataTableWorking> nghiemthu_cat_mat_duong,
      String id) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? accessToken = prefs.getString(Constant.accessToken);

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
      var url = Uri.parse(ApiService.baseUrl +
          ApiService.apiRoute.getContractFull +
          id +
          "/settlement");
      print(url);

      ReportWorkingModel req = ReportWorkingModel(
          nghiemthuDaoDuong: nghiemthu_dao_duong,
          nghiemthuTaiLap: nghiemthu_tai_lap,
          nghiemthuLapDat: nghiemthu_lap_dat,
          nghiemthuCatMatDuong: nghiemthu_cat_mat_duong);

      var body = jsonEncode(req);

      http.Response response =
      await http.put(url, headers: headers, body: body);
      print(response.statusCode);
      if (response.statusCode == 200) {
        print(response.body);
        final json = jsonDecode(response.body);
        res = ResponseModel.fromJson(json);
      } else if (response.statusCode == 403 || response.statusCode == 401) {
        res.error = true;
        res.message = "forbidden";
      }
    } catch (error) {
      print(error);
    }
    return res;
  }

  static Future<ResponseModel> acceptWorking(
      WorkingModel model, List<PhaseFile> listPhaseFiles, String id,
      {List<String> deletedFiles = const []}) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? accessToken = prefs.getString(Constant.accessToken);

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
      var url = Uri.parse(
          ApiService.baseUrl + ApiService.apiRoute.acceptWorking + id);
      print(url);

      var request = http.MultipartRequest('PUT', url);
      request.headers.addAll(headers);

      if (model.contractIsTrouble == true) {
        request.fields["contract_is_trouble"] =
            model.contractIsTrouble!.toString();
        request.fields["contract_trouble_reason"] =
            model.contractTroubleReason!.toString();
      } else {
        request.fields["location_clock"] = model.locationClock!;
        request.fields["updateConstructionInfo"] =
            model.updateConstructionInfo!.toString();
      }
      request.fields["contract_uuid"] = model.contractUuid!;
      request.fields["confirm_person"] = model.confirmPerson!;
      request.fields["confirm_person_department"] =
      model.confirmPersonDepartment!;
      request.fields["tracking_number"] = model.trackingNumber!.toString();

      List<String> constructionPhases = [];

      for (int i = 0; i < listPhaseFiles.length; i++) {
        PhaseFile phaseFile = listPhaseFiles[i];
        var multipart = http.MultipartFile(
          "multiple",
          phaseFile.file.readAsBytes().asStream(),
          phaseFile.file.lengthSync(),
          filename: phaseFile.file.path.split("/").last,
        );
        request.files.add(multipart);
        constructionPhases.add(phaseFile.phase);
      }
      request.fields["construction_phases"] = jsonEncode(constructionPhases);
      if (deletedFiles.isNotEmpty) {
        request.fields["deletedFilesList"] = jsonEncode(deletedFiles);
      }

      var response = await request.send();
      if (response.statusCode == 200) {
        final respStr = await response.stream.bytesToString();
        final json = jsonDecode(respStr);
        res = ResponseModel.fromJson(json);
      } else if (response.statusCode == 403 || response.statusCode == 401) {
        res.error = true;
        res.message = "forbidden";
      }
    } catch (error) {
      print(error);
    }
    return res;
  }
}