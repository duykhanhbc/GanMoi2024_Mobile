import 'dart:convert';
import 'dart:io';

import 'package:dichvucapnuoc/controls/suppervisor_controller.dart';
import 'package:dichvucapnuoc/models/fullcontract_model.dart';
import 'package:dichvucapnuoc/models/materialinfor_model.dart';
import 'package:dichvucapnuoc/shares/component/card_customer.dart';
import 'package:dichvucapnuoc/shares/component/card_drawtechnical.dart';
import 'package:dichvucapnuoc/shares/component/card_material.dart';
import 'package:dichvucapnuoc/shares/component/card_material_old.dart';
import 'package:dichvucapnuoc/shares/component/card_materialview.dart';
import 'package:dichvucapnuoc/shares/component/card_peachbucket.dart';
import 'package:dichvucapnuoc/shares/component/card_peachbucketview.dart';
import 'package:dichvucapnuoc/shares/component/cardsuppervisor_acceptancerecord.dart';
import 'package:dichvucapnuoc/shares/component/cardview_survey.dart';
import 'package:dichvucapnuoc/shares/component/row_textfield.dart';
import 'package:dichvucapnuoc/shares/component/take_picture.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class SuppervisorScreen extends StatefulWidget {
  const SuppervisorScreen({
    super.key,
  });

  @override
  State<SuppervisorScreen> createState() => _SuppervisorScreenState();
}

class _SuppervisorScreenState extends State<SuppervisorScreen> {
  SuppervisorController suppervisorCtl = Get.find();

  @override
  void initState() {
    super.initState();
  }

  getPictureCameraAndGallery(ImageSource source) async {
    try {
      final image = await ImagePicker().pickImage(source: source);
      if (image == null) return;
      suppervisorCtl.SetFilePicture(image);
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
        title: const Text("Giám sát thi công"),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(topLeft: Radius.circular(10.0)),
          ),
          child: Center(
            child: Container(
              margin: const EdgeInsets.all(5.0),
              child: Column(
                children: [
                  CarCustomer(
                      title: "Thông tin khách hàng",
                      constract: suppervisorCtl.contractSelect.value),
                  const SizedBox(
                    height: 10,
                  ),
                  CarViewSurvey(
                      title: "Khảo sát",
                      constract: suppervisorCtl.contractSelect.value),
                  const SizedBox(
                    height: 10,
                  ),
                  CardDrawtechnical(
                    title: "Bản vẽ",
                    fileDigUrl: suppervisorCtl
                                .contractSelect.value!.permissionDigFiles !=
                            null
                        ? suppervisorCtl.contractSelect.value!
                            .permissionDigFiles!.permissionDigDocumentUrl!
                        : "",
                      fileType: suppervisorCtl.contractSelect.value!
                          .permissionDigFiles !=null?
                      suppervisorCtl.contractSelect.value!
                          .permissionDigFiles!.permissionDigDocumentType!:""
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Obx(() => CardPeachBucketView(
                      title: "Thông tin phui đào",
                      listData: suppervisorCtl.listTextureInit.value)),
                  const SizedBox(
                    height: 10,
                  ),
                  Obx(() => CardMaterialView(
                      title: "Thông tin vật tư",
                      listData: suppervisorCtl.listMaterialSurey.value)),
                  const SizedBox(
                    height: 10,
                  ),
                  CardSuppervisorAcceptanceRecord(title: "Biên bản nghiệm thu"),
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
                    child: const Text("Chụp ảnh giám sát thi công",
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold)),
                  ),
                  Container(
                    width: double.infinity,
                    alignment: Alignment.centerLeft,
                    margin: EdgeInsets.all(5),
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
                                width: 10,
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
                              () => suppervisorCtl.isLoading.value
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
                                        itemCount: suppervisorCtl
                                            .listFilePictreAdd.value.length,
                                        gridDelegate:
                                            const SliverGridDelegateWithFixedCrossAxisCount(
                                                crossAxisCount: 3,
                                                crossAxisSpacing: 5,
                                                mainAxisSpacing: 5),
                                        itemBuilder: (context, index) {
                                          return GestureDetector(
                                            onLongPress: () {
                                               showAlertDialogDeletePicture(context, suppervisorCtl.listFilePictreAdd.value[index]);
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
                                                File(suppervisorCtl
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
                  Container(
                    child: RowTextField(
                      title: "Ghi chú",
                      inputType: TextInputType.text,
                      onChanged: (value) {
                        suppervisorCtl.setNote(value);
                      },
                    ),
                  ),
                  Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    margin: const EdgeInsets.only(top: 10.0),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: ElevatedButton(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text(
                                  "Kiểm tra lại",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold),
                                ),
                                Icon(
                                  Icons.arrow_back,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                            onPressed: () {
                              suppervisorCtl.acceptSupperVisor(context, true);
                            },
                            style: ElevatedButton.styleFrom(
                                minimumSize: Size.fromHeight(50),
                                backgroundColor: Color(0xFF1182C6),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20))),
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          flex: 1,
                          child: ElevatedButton(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text(
                                  "Xác nhận",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold),
                                ),
                                Icon(
                                  Icons.send_to_mobile_outlined,
                                  color: Colors.white,
                                ),
                              ],
                            ),
                            onPressed: () {
                              suppervisorCtl.acceptSupperVisor(context, false);
                            },
                            style: ElevatedButton.styleFrom(
                                minimumSize: Size.fromHeight(50),
                                backgroundColor: Color(0xFF1182C6),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20))),
                          ),
                        ),
                      ],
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
        suppervisorCtl.DeleteFileReplace(file);
        Navigator.of(context, rootNavigator: true).pop();
      },
    );

    // set up the AlertDialog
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
    child: Text(content),
    onPressed: () {
      Navigator.of(context).pop();
    },
  );

  // Create AlertDialog
  AlertDialog alert = AlertDialog(
    title: Text("Simple Alert"),
    content: Text("This is an alert message."),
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
