import 'dart:convert';

import 'package:dichvucapnuoc/constants/constant.dart';
import 'package:dichvucapnuoc/models/response_model.dart';
import 'package:dichvucapnuoc/models/supervisor_model.dart';
import 'package:dichvucapnuoc/services/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class SupperVisorService {
  static Future<ResponseModel> acceptSupperVisor(SupperVisorModel model, String id) async {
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
      var url = Uri.parse(ApiService.baseUrl + ApiService.apiRoute.acceptSuppervisor +model.contract_uuid!);


      var request =  http.MultipartRequest('PUT', url);
      request.headers.addAll(headers);
      if(model.constructionRecheck ==true){
        request.fields["constructionRecheck"] =model.constructionRecheck!.toString();
      }
      request.fields["page_supervision_note"] =model.page_supervision_note??"";
      request.fields["contract_uuid"] =model.contract_uuid!;
      request.fields["confirm_person"] =model.confirm_person!;
      request.fields["confirm_person_department"] =model.confirm_person_department!;
      request.fields["tracking_number"] =model.tracking_number!.toString();
      request.fields["constructionSupervisorConfirm"] =model.constructionSupervisorConfirm!.toString();
          model.listFile?.forEach((file){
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