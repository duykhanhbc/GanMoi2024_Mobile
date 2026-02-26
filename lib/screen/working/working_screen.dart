import 'dart:io';

import 'package:dichvucapnuoc/constants/constant.dart';
import 'package:dichvucapnuoc/controls/working_controller.dart';
import 'package:dichvucapnuoc/models/fullcontract_model.dart';
import 'package:dichvucapnuoc/models/material_model.dart';
import 'package:dichvucapnuoc/shares/component/card_drawtechnical.dart';
import 'package:dichvucapnuoc/shares/component/cardworking_acceptancerecord.dart';
import 'package:dichvucapnuoc/shares/component/card_customer.dart';
import 'package:dichvucapnuoc/shares/component/card_material.dart';
import 'package:dichvucapnuoc/shares/component/card_peachbucket.dart';
import 'package:dichvucapnuoc/shares/component/cardview_survey.dart';
import 'package:dichvucapnuoc/shares/component/row_spiner.dart';
import 'package:dichvucapnuoc/shares/component/row_spinnersearch.dart';
import 'package:dichvucapnuoc/shares/component/row_textfield.dart';
import 'package:dichvucapnuoc/shares/component/take_picture.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class WorkingScreen extends StatefulWidget {
  const WorkingScreen({super.key});

  @override
  State<WorkingScreen> createState() => _WorkingScreenState();
}

class _WorkingScreenState extends State<WorkingScreen> {
  WorkingController workingCtl = Get.find();

  @override
  void initState() {
    super.initState();
  }

  getPictureCameraAndGallery(ImageSource source) async {
    try {
      final image = await ImagePicker().pickImage(source: source);
      if (image == null) return;
      workingCtl.SetFilePicture(image);
    } on PlatformException catch (error) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
            onPressed: () {
              Navigator.pop(context);
            },
            color: Colors.white),
        title: const Text("Thi Công"),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(topLeft: Radius.circular(10.0))),
          child: Center(
            child: Container(
              margin: const EdgeInsets.all(5.0),
              child: Column(
                children: [
                  CarCustomer(
                      title: "Thông tin khách hàng",
                      constract: workingCtl.contractSelect.value),
                  const SizedBox(
                    height: 10,
                  ),
                  Obx(
                    () => CarViewSurvey(
                        title: "Khảo sát",
                        constract: workingCtl.contractSelect.value),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  CardDrawtechnical(
                    title: "Bản vẽ",
                    fileDigUrl:
                        workingCtl.contractSelect.value!.permissionDigFiles !=
                                null
                            ? workingCtl.contractSelect.value!
                                .permissionDigFiles!.permissionDigDocumentUrl!
                            : "",
                    fileType: workingCtl.contractSelect.value!
                        .permissionDigFiles !=null?
                    workingCtl.contractSelect.value!
                        .permissionDigFiles!.permissionDigDocumentType!:""
                    ,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  CardPeachBucket(
                    title: "Phui đào thi công",
                    enableAdd: true,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  CardMaterial(
                    title: "Vật tư thi công",
                    enableAdd: true,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    margin: const EdgeInsets.only(top: 10.0),
                    height: 40,
                    decoration: const BoxDecoration(
                        color: Color.fromARGB(255, 172, 207, 236),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        )),
                    child: const Text("Thông tin thi công",
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold)),
                  ),
                  Container(
                    child: Column(
                      children: [
                        RowSpiner(
                          title: "Trạng thái hồ sơ",
                          values: Constant.statusContracts,
                          onChanged: (value) {
                            workingCtl.setTrouble(value);
                          },
                        ),
                        Obx(
                          () => workingCtl.contract_is_trouble.value
                              ? RowSpiner(
                                  title: "Lý do trở ngại",
                                  values: Constant.listTroubleWorking,
                                  onChanged: (value) {
                                    workingCtl.setTroubleReason(value);
                                  },
                                )
                              : const SizedBox(),
                        ),
                        Obx(() => workingCtl.contract_trouble_reason_other.value
                            ? RowTextField(
                                title: "Lý do khác",
                                inputType: TextInputType.text,
                                onChanged: (value) {
                                  workingCtl.setTroubleReasonOther(value);
                                },
                              )
                            : const SizedBox()),
                        RowSpiner(
                          title: "Vị trí ĐH",
                          values: Constant.listPosisionWaterMeter,
                          onChanged: (value) {
                            workingCtl.dataWorking.value.locationClock = value;
                          },
                        ),

                      ],
                    ),
                  ),
                  CardWorkingAcceptanceRecord(title: "Biên bản nghiệm thu"),
                  Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    margin: const EdgeInsets.only(top: 10.0),
                    height: 40,
                    decoration: const BoxDecoration(
                        color: Color.fromARGB(255, 172, 207, 236),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        )),
                    child: const Text("Chụp ảnh khảo sát",
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold)),
                  ),
                  Container(
                    width: double.infinity,
                    alignment: Alignment.centerLeft,

                    padding: EdgeInsets.only(
                        top: 10, left: 10, right: 10, bottom: 25),
                    // decoration: BackGroundImage.backGroundTabCustomer,
                    child: Column(
                      children: [
                        Container(
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: ElevatedButton(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Text(
                                        "Chụp",
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Icon(
                                        Icons.camera_alt_sharp,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                  onPressed: () {
                                    getPictureCameraAndGallery(
                                        ImageSource.camera);
                                  },
                                  style: ElevatedButton.styleFrom(
                                      minimumSize: Size.fromHeight(50),
                                      backgroundColor: Color(0xFF1182C6),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(20))),
                                ),
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              Expanded(
                                flex: 1,
                                child: ElevatedButton(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Text(
                                        "Máy",
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Icon(
                                        Icons.perm_media_sharp,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                  onPressed: () {
                                    getPictureCameraAndGallery(
                                        ImageSource.gallery);
                                  },
                                  style: ElevatedButton.styleFrom(
                                      minimumSize: Size.fromHeight(50),
                                      backgroundColor: Color(0xFF1182C6),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(20))),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            Obx(
                              () => workingCtl.isLoading.value
                                  ? CircularProgressIndicator()
                                  : Container(
                                      margin: EdgeInsets.only(top: 10),
                                      width: double.infinity,
                                      height: 125,
                                      padding: EdgeInsets.all(2),
                                      decoration: BoxDecoration(
                                        border: Border.all(width: 1),
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      child: GridView.builder(
                                        itemCount: workingCtl
                                            .listFilePictreAdd.value.length,
                                        gridDelegate:
                                            const SliverGridDelegateWithFixedCrossAxisCount(
                                                crossAxisCount: 3,
                                                crossAxisSpacing: 5,
                                                mainAxisSpacing: 5),
                                        itemBuilder: (context, index) {
                                          return GestureDetector(
                                            onLongPress: () {
                                               showAlertDialogDeletePicture(context, workingCtl.listFilePictreAdd.value[index]);
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                  border: Border.all(
                                                    width: 1,
                                                    color: Colors.black,
                                                  )),
                                              child: Image.file(
                                                File(workingCtl
                                                    .listFilePictreAdd
                                                    .value[index]
                                                    .path),
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Container(
                    width: 200,
                    child: ElevatedButton(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            "Xác nhận",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                          Icon(
                            Icons.send_and_archive_outlined,
                            color: Colors.white,
                          ),
                        ],
                      ),
                      onPressed: () {
                        if(workingCtl.contractSelect.value.constructionStatus =="Đã phân công" &&
                            workingCtl.contractSelect.value.constructionResponsiblePerson !=null &&
                            workingCtl.contractSelect.value.constructionResponsiblePerson !=""
                        ) {
                          workingCtl.acceptReportWorking(context);
                        }else{
                          showAlertDialog(context, "Lõi xác nhận thi công"+"\r\n"+"Chưa phân công trách nhiệm cho nhân viên");
                        }
                      },
                      style: ElevatedButton.styleFrom(
                          minimumSize: Size.fromHeight(50),
                          backgroundColor: Color(0xFF1182C6),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20))),
                    ),
                  ),
                  SizedBox(
                    height: 50,
                  )
                ],
              ),
            ),
          ),
        ),
      )),
    );
  }
  showAlertDialogDeletePicture(BuildContext context,XFile file) {
    // set up the buttons
    Widget cancelButton = OutlinedButton(
      child: Text("Hủy"),
      onPressed:  () {
        Navigator.of(context, rootNavigator: true).pop();
      },
    );
    Widget continueButton = OutlinedButton(
      child: Text("Xoá ảnh"),
      onPressed:  () {
        workingCtl.DeleteFileReplace(file);
        Navigator.of(context, rootNavigator: true).pop();
      },
    );

    AlertDialog alert = AlertDialog(
      title: Text("Thông báo"),
      content: Wrap(
        children: [
          Container(
              margin: EdgeInsets.only(bottom: 10),
              child: Text("Bạn muốn xóa ảnh này?")),
          Container(

            child: Image.file(File(file.path)),)
        ],
      ),

      actions: [
        cancelButton,
        continueButton,
      ],
    );

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

}

showAlertDialog(BuildContext context, String content) {
  // Create button
  Widget okButton = ElevatedButton(
    child: Text("Xác nhận"),
    onPressed: () {
      Navigator.of(context).pop();
    },
  );

  // Create AlertDialog
  AlertDialog alert = AlertDialog(
    title: Text("Thông báo"),
    content: Text(content),
    actions: [
      okButton,
    ],
  );

  // show the dialog
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}
