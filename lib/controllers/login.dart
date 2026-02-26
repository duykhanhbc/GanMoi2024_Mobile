
import 'dart:developer';

import 'package:dichvukhanghang/models/login_model.dart';
import 'package:dichvukhanghang/services/login_service.dart';
import 'package:get/get.dart';


class LoginController extends GetxController {
  RxBool isObscurePassword = true.obs;
  RxInt isLogin = 0.obs;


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

  isLogginAppActive(context, user, pass) async {
    print("start");
    LoginModel res = await LoginService.loginApi(user,pass);
    print("end");
    print(res.data!.username);
    // Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) =>  UserScreen(datalogin: LoginModel()),));
    // log(user);



  }
}
