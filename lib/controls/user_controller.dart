import 'package:dichvucapnuoc/screen/login/login_screen.dart';
import 'package:dichvucapnuoc/screen/supervisor/contractsupervisor_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dichvucapnuoc/constants/constant.dart';

import '../screen/survey/contractssurvey_screen.dart';
import '../screen/working/contractworking_sceen.dart';

class UserController extends GetxController {
  late BuildContext context ;
  setContext({required context}){
    this.context = context;
  }
  pageChange({ required page, required title}) {
    switch (page) {
      case Constant.surveyScreen:
        {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ContractsSurveyScreen(
                  title: title,
                ),
              ));
          break;
        }
      case Constant.workingScreen:
        {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ContractWorkingScreen(
                  title: title,
                ),
              ));
          break;
        }
      case Constant.superviseScreen:
        {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ContractSuppervisorScreen(
                  title: title,
                ),
              ));
          break;
        }
      case Constant.loginScreen:
        {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (context) => LoginScreen(),
            ),
                (Route<dynamic> route) => false,
          );
          break;
        }
    }
  }
}
