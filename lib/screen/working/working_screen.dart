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

  getPicture(ImageSource source, String phase) async {
    try {
      final image = await ImagePicker().pickImage(source: source);
      if (image == null) return;
      if (phase == "before") {
        workingCtl.setFileBeforeConstruction(image);
      } else if (phase == "during") {
        workingCtl.setFileDuringConstruction(image);
      } else if (phase == "after") {
        workingCtl.setFileAfterConstruction(image);
      }
    } on PlatformException catch (error) {}
  }

  Widget _buildPhotoSection({
    required String title,
    required Color headerColor,
    required RxList<PhotoItem> fileList,
    required Function(PhotoItem) onDelete,
    required String phase,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          margin: const EdgeInsets.only(top: 10.0),
          height: 40,
          decoration: BoxDecoration(
            color: headerColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
          ),
          child: Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 4),
              const Text(
                "*",
                style: TextStyle(color: Colors.red, fontSize: 16),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      Text("Chụp",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold)),
                      Icon(Icons.camera_alt_sharp, color: Colors.white),
                    ],
                  ),
                  onPressed: () => getPicture(ImageSource.camera, phase),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(45),
                    backgroundColor: const Color(0xFF1182C6),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      Text("Thư viện",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold)),
                      Icon(Icons.perm_media_sharp, color: Colors.white),
                    ],
                  ),
                  onPressed: () => getPicture(ImageSource.gallery, phase),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(45),
                    backgroundColor: const Color(0xFF1182C6),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                  ),
                ),
              ),
            ],
          ),
        ),

        Obx(
              () => fileList.isEmpty
              ? Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(5),
            ),
            child: const Center(
              child: Text("Chưa có ảnh", style: TextStyle(color: Colors.grey)),
            ),
          )
              : Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              border: Border.all(width: 1),
              borderRadius: BorderRadius.circular(5),
            ),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: fileList.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 5,
                mainAxisSpacing: 5,
              ),
              itemBuilder: (context, index) {
                PhotoItem photo = fileList[index];
                return GestureDetector(
                  onLongPress: () {
                    _showDeleteDialog(context, photo, onDelete);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(width: 1, color: Colors.black),
                    ),
                    child: photo.isNew
                        ? Image.file(File(photo.newFile!.path), fit: BoxFit.cover)
                        : Image.network(photo.oldUrl!, fit: BoxFit.cover),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
            onPressed: () => Navigator.pop(context), color: Colors.black),
        title: const Text("Thi Công"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            decoration: const BoxDecoration(
                borderRadius:
                BorderRadius.only(topLeft: Radius.circular(10.0))),
            child: Center(
              child: Container(
                margin: const EdgeInsets.all(5.0),
                child: Column(
                  children: [
                    CarCustomer(
                        title: "Thông tin khách hàng",
                        constract: workingCtl.contractSelect.value),
                    const SizedBox(height: 10),
                    Obx(
                          () => CarViewSurvey(
                          title: "Khảo sát",
                          constract: workingCtl.contractSelect.value),
                    ),
                    const SizedBox(height: 10),
                    CardDrawtechnical(
                      title: "Bản vẽ",
                      fileDigUrl: workingCtl.contractSelect.value!
                          .permissionDigFiles !=
                          null
                          ? workingCtl.contractSelect.value!.permissionDigFiles!
                          .permissionDigDocumentUrl!
                          : "",
                      fileType: workingCtl.contractSelect.value!
                          .permissionDigFiles !=
                          null
                          ? workingCtl.contractSelect.value!.permissionDigFiles!
                          .permissionDigDocumentType!
                          : "",
                    ),
                    const SizedBox(height: 10),
                    CardPeachBucket(
                      title: "Phui đào thi công",
                      enableAdd: true,
                    ),
                    const SizedBox(height: 10),
                    CardMaterial(
                      title: "Vật tư thi công",
                      enableAdd: true,
                    ),
                    const SizedBox(height: 10),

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
                          Obx(() =>
                          workingCtl.contract_trouble_reason_other.value
                              ? RowTextField(
                            title: "Lý do khác",
                            inputType: TextInputType.text,
                            onChanged: (value) {
                              workingCtl
                                  .setTroubleReasonOther(value);
                            },
                          )
                              : const SizedBox()),
                          RowSpiner(
                            title: "Vị trí ĐH",
                            values: Constant.listPosisionWaterMeter,
                            onChanged: (value) {
                              workingCtl.dataWorking.value.locationClock =
                                  value;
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
                      child: const Text("Chụp ảnh thi công",
                          style: TextStyle(
                              fontSize: 17, fontWeight: FontWeight.bold)),
                    ),
                    Container(
                      padding: const EdgeInsets.only(
                          top: 10, left: 10, right: 10, bottom: 10),
                      child: Column(
                        children: [
                          _buildPhotoSection(
                            title: "Trước thi công",
                            headerColor: const Color.fromARGB(255, 200, 230, 201),
                            fileList: workingCtl.listFileBeforeConstruction,
                            onDelete: workingCtl.deleteFileBeforeConstruction,
                            phase: "before",
                          ),
                          _buildPhotoSection(
                            title: "Trong thi công",
                            headerColor: const Color.fromARGB(255, 255, 236, 179),
                            fileList: workingCtl.listFileDuringConstruction,
                            onDelete: workingCtl.deleteFileDuringConstruction,
                            phase: "during",
                          ),
                          _buildPhotoSection(
                            title: "Sau thi công",
                            headerColor: const Color.fromARGB(255, 255, 205, 210),
                            fileList: workingCtl.listFileAfterConstruction,
                            onDelete: workingCtl.deleteFileAfterConstruction,
                            phase: "after",
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),
                    Container(
                      width: 200,
                      child: ElevatedButton(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: const [
                            Text(
                              "Xác nhận",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                            Icon(Icons.send_and_archive_outlined,
                                color: Colors.white),
                          ],
                        ),
                        onPressed: () {
                          if (
                          (workingCtl.contractSelect.value.constructionStatus == "Đã phân công" ||
                              workingCtl.contractSelect.value.constructionStatus == "Đã cập nhật thi công") &&
                              workingCtl.contractSelect.value.constructionResponsiblePerson != null &&
                              workingCtl.contractSelect.value.constructionResponsiblePerson != ""
                          ) {
                            workingCtl.acceptReportWorking(context);
                          } else {
                            showAlertDialog(
                                context,
                                "Lõi xác nhận thi công" +
                                    "\r\n" +
                                    "Chưa phân công trách nhiệm cho nhân viên");
                          }
                        },
                        style: ElevatedButton.styleFrom(
                            minimumSize: const Size.fromHeight(50),
                            backgroundColor: const Color(0xFF1182C6),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20))),
                      ),
                    ),
                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, PhotoItem photo, Function(PhotoItem) onDelete) {
    Widget cancelButton = OutlinedButton(
      child: const Text("Hủy"),
      onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
    );
    Widget continueButton = OutlinedButton(
      child: const Text("Xoá ảnh"),
      onPressed: () {
        onDelete(photo);
        Navigator.of(context, rootNavigator: true).pop();
      },
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Thông báo"),
          content: Wrap(
            children: [
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                child: const Text("Bạn muốn xóa ảnh này?"),
              ),
              photo.isNew
                  ? Image.file(File(photo.newFile!.path))
                  : Image.network(photo.oldUrl!),
            ],
          ),
          actions: [cancelButton, continueButton],
        );
      },
    );
  }
}

showAlertDialog(BuildContext context, String content) {
  Widget okButton = ElevatedButton(
    child: const Text("Xác nhận"),
    onPressed: () => Navigator.of(context).pop(),
  );

  AlertDialog alert = AlertDialog(
    title: const Text("Thông báo"),
    content: Text(content),
    actions: [okButton],
  );

  showDialog(
    context: context,
    builder: (BuildContext context) => alert,
  );
}