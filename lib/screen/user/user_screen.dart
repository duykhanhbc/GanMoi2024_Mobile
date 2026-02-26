import 'package:dichvucapnuoc/constants/constant.dart';
import 'package:dichvucapnuoc/controls/login_controller.dart';
import 'package:dichvucapnuoc/controls/material_controller.dart';
import 'package:dichvucapnuoc/controls/user_controller.dart';
import 'package:dichvucapnuoc/models/login_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({required this.datalogin, super.key});

  final LoginModel datalogin;

  @override
  Widget build(BuildContext context) {
    LoginController loginCtl = Get.find();
    UserController userCtl = Get.put(UserController());
    userCtl.setContext(context: context);
    Get.put(MaterialContrller());
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.blue[100],
      body: SafeArea(
        child: SingleChildScrollView(
          child: Stack(
            children: [
              Container(
                margin: EdgeInsets.only(top: size.height * 0.2, left: 20, right: 20),
                padding: EdgeInsets.only(top: 20),
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                    )),
                child: Column(
                  children: [
                    Container(
                      height: size.height * 0.15,
                      width: size.width * 0.8,
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: BorderRadius.circular(size.height * 0.1),
                      ),
                      child: Obx(() => ElevatedButton(
                            onPressed: loginCtl.isKhaoSat == true
                                ? () {
                              userCtl.pageChange(

                                        page: Constant.surveyScreen,
                                        title: "Hồ sơ Khảo sát");
                                  }
                                : (){},
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50)),
                              backgroundColor: loginCtl.isKhaoSat == true?Colors.lightBlueAccent:Colors.lightBlue[800],
                            ),
                            child: const Text(
                              "Khảo sát",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Colors.black),
                            ),
                          )),
                    ),
                    SizedBox(
                      height: 20,
                      width: size.width,
                    ),
                    Container(
                        height: size.height * 0.15,
                        width: size.width * 0.8,
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius:
                              BorderRadius.circular(size.height * 0.1),
                        ),
                        child: Obx(()=> ElevatedButton(
                          onPressed: loginCtl.isThiCong == true?() {
                            userCtl.pageChange(

                                page: Constant.workingScreen,
                                title: "Hồ sơ Tổ chức thi công");
                          }:(){},
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                            backgroundColor:  loginCtl.isThiCong == true?Colors.lightBlueAccent:Colors.lightBlue[800],
                          ),
                          child: const Text("Tổ chức thi công",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Colors.black)),
                        )
                        ),
                    ),
                    SizedBox(
                      height: 20,
                      width: size.width,
                    ),
                    Container(
                        height: size.height * 0.15,
                        width: size.width * 0.8,
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius:
                              BorderRadius.circular(size.height * 0.1),
                        ),
                        child: Obx(()=>ElevatedButton(
                          onPressed: loginCtl.isGiamSat == true?() {
                            userCtl.pageChange(

                                page: Constant.superviseScreen,
                                title: "Hồ sơ Giám sát thi công");
                          }:(){},
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(50)),
                            backgroundColor:loginCtl.isGiamSat == true? Colors.lightBlueAccent:Colors.lightBlue[800],
                          ),
                          child: const Text("Giám sát thi công",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Colors.black)),
                        )),
                    ),
                    SizedBox(
                      height: 20,
                      width: size.width,
                    ),
                    Container(
                        height: size.height * 0.15,
                        width: size.width * 0.8,
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius:
                              BorderRadius.circular(size.height * 0.1),
                        ),
                        child: ElevatedButton(
                          onPressed: () {
                            userCtl.pageChange(

                                page: Constant.loginScreen,
                                title: "Hồ sơ Giám sát thi công");
                          },
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(50)),
                            backgroundColor: Colors.lightBlueAccent,
                          ),
                          child: const Text("Đăng xuất",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Colors.black)),
                        )),
                    Container(
                      margin:const EdgeInsets.only(top: 15.0, bottom: 5),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Text(Constant.versionApp, style: TextStyle(
                            fontWeight: FontWeight.bold
                        ),),
                      ),
                    )
                  ],
                ),
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Container(
                        margin:
                            const EdgeInsets.only(top: 30, left: 10, right: 10),
                        width: 110,
                        height: 110,
                        decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                                image: AssetImage("assets/images/logo_gd.png"),
                                fit: BoxFit.fill)),
                      ),
                      Container(
                        margin: const EdgeInsets.only(
                          top: 30,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                Text("Tài khoản: ",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                        fontSize: 16)),
                                Container(
                                  child: Text(
                                    '${datalogin.data!.username}',
                                    softWrap: false,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                )
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  child: Text("Họ & tên: ",
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                          fontSize: 18)),
                                ),
                                SizedBox(
                                  width: size.width - 230,
                                  child: Text(
                                    '${datalogin.data!.fullName}',
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                )
                              ],
                            ),
                            Row(
                              children: [
                                Text("Phòng: ",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                        fontSize: 18)),
                                Text(
                                  '${datalogin.data!.departmentName}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.normal,
                                  ),
                                )
                              ],
                            ),
                            Row(
                              children: [
                                Text("Mã NV: ",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                        fontSize: 18)),
                                Text(
                                  '${datalogin.data!.staffCode}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.normal,
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
