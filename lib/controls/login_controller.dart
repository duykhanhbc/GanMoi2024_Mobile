


import 'dart:convert';

import 'package:dichvucapnuoc/constants/constant.dart';
import 'package:dichvucapnuoc/controls/material_controller.dart';
import 'package:dichvucapnuoc/models/login_model.dart';
import 'package:dichvucapnuoc/models/pageview_model.dart';
import 'package:dichvucapnuoc/screen/user/user_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';


import '../services/login_service.dart';
class LoginController extends GetxController {
  RxBool isObscurePassword = true.obs;
  RxInt isLogin = 0.obs;
  Rx<DataLogin> dataLogin = DataLogin().obs;
  TextEditingController userTxtE = TextEditingController();
  TextEditingController passTxtE = TextEditingController();
  RxBool isKhaoSat = false.obs;
  RxBool isThiCong = false.obs;
  RxBool isGiamSat = false.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    getSettingLogin();
  }
  getSettingLogin() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      userTxtE.text =  (prefs.getString(Constant.userApp)) as String;
      passTxtE.text = (prefs.getString(Constant.passApp)) as String;
    }catch(e){
      throw(Exception);
    }
  }
  isObscurePasswordActive() {
    isObscurePassword.value = !isObscurePassword.value;
  }

  isValidatorStatusLoginActive() {
    if (isLogin.value == 0) {
      return "Login app:";
    } else if (isLogin.value == 1) {
      return "Login app successful";
    } else {
      return "Login app error";
    }
  }
  validatorUserName(value) {
    if (value == null || value.isEmpty) {
      return "Please enter username";
    } else if (value.length < 4) {
      return "at least enter 4 characters";
    } else if (value.length > 13) {
      return "maximum characters is 13";
    } else {}
    return null;
  }

  isLogginAppActive(context) {
    // log(user);
    // Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) =>  UserScreen(datalogin: LoginModel()),));  
    // log(user);
    String user = userTxtE.text.toString();
    String pass = passTxtE.text.toString();
    isKhaoSat.value = false;
    isThiCong.value = false;
    isGiamSat.value = false;
    LoginService.loginApi(user, pass).then(
      (value) async {

        if (value.error == false) {
          final SharedPreferences prefs = await SharedPreferences.getInstance(); 
          await prefs.setString(Constant.accessToken, value.data?.accessToken??"");
          await prefs.setString(Constant.refreshToken, value.data?.refreshToken??"");
          await prefs.setString(Constant.userApp, user);
          await prefs.setString(Constant.passApp, pass);
          isLogin.value = 1;
          dataLogin.value = value.data!;
          final listJson = jsonDecode(value.data!.pageViews!);

          for(int i =0 ; i< listJson.length ; i++) {
            Map<String,dynamic> jsonData =listJson[i];
            PageViewModel pageView = PageViewModel.fromJson(jsonData);
            if(pageView.name =="Khảo sát"){
              isKhaoSat.value = true;
            }else   if(pageView.name =="Tổ chức thi công"){
              isThiCong.value = true;
            }else   if(pageView.name =="Giám sát thi công"){
              isGiamSat.value = true;
            }

          }
          Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (context) => UserScreen(
              datalogin: value,

            ),
          ));
        } else {
          isLogin.value = 2;
        }
      },
    );
  /*
    if(user =="admin" && pass == "123456"){
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const MainScreen1(),));  
      isLogin.value = 1;
    }else{
      isLogin.value = 2;
    }
    */
  }
}
