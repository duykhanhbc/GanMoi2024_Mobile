import 'package:dichvucapnuoc/controls/working_controller.dart';
import 'package:dichvucapnuoc/models/material_model.dart';
import 'package:dichvucapnuoc/screen/working/working_screen.dart';
import 'package:dichvucapnuoc/shares/component/card_material_old.dart';
import 'package:dichvucapnuoc/shares/component/header_expand.dart';
import 'package:dichvucapnuoc/shares/component/row_material.dart';
import 'package:dichvucapnuoc/shares/component/row_spiner.dart';
import 'package:dichvucapnuoc/shares/component/row_spinermaterial.dart';
import 'package:dichvucapnuoc/shares/component/row_spinnersearch.dart';
import 'package:dichvucapnuoc/shares/component/row_textfield.dart';
import 'package:dichvucapnuoc/shares/component/table_cutstreet.dart';
import 'package:dichvucapnuoc/shares/component/table_digginguproad.dart';
import 'package:dichvucapnuoc/shares/component/table_digroad.dart';
import 'package:dichvucapnuoc/shares/component/table_filllandstatus.dart';
import 'package:dichvucapnuoc/shares/component/table_installinfomation.dart';
import 'package:dichvucapnuoc/shares/component/table_spreadsandtopipe.dart';
import 'package:dichvucapnuoc/shares/component/table_transportexcesssoil.dart';
import 'package:dichvucapnuoc/shares/component/table_volumeofplasticused.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardWorkingAcceptanceRecord extends StatefulWidget {
  final String title;

  const CardWorkingAcceptanceRecord({super.key, required this.title, g});

  @override
  State<CardWorkingAcceptanceRecord> createState() =>
      _CardWorkingAcceptanceRecordState();
}

class _CardWorkingAcceptanceRecordState
    extends State<CardWorkingAcceptanceRecord> {
  WorkingController workingCtl = Get.find();
  bool expand = false;

  void changeExpand() {
    setState(() {
      expand = !expand;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
        child: Column(
          children: [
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
              child: Text(widget.title,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            ),
            Obx(
              () => TableInstallInfomation(
                title: "Thông tin lắp đặt",
                data: workingCtl.dataWorkPage.value,
                onChanged: (value) {
                  workingCtl.setDataInstallInfomation(value);
                },
                enable: false,
              ),
            ),


          ],
        ),
      ),
    ]);
  }

  dialogEdit(MaterialData material) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Điều chỉnh vật tư"),
            scrollable: true,
            content: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowSpinerSearch(
                    title: "Mã vật tư",
                    values: workingCtl.materialCtl.listProductCode.value,
                    value: material.productCode!,
                    onChanged: (value) {
                      setState(() {
                        //    widget.rowPeachBucket.textTure = value;
                      });
                    },
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowSpinerSearch(
                    title: "Tên vật tư",
                    value: material.productName!,
                    values: workingCtl.materialCtl.listProductName.value,
                    onChanged: (value) {
                      setState(() {
                        //    widget.rowPeachBucket.textTure = value;
                      });
                    },
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowTextField(
                    title: "Số lượng",
                    value: material.productQuantity!.toString(),
                    inputType: TextInputType.number,
                    onChanged: (value) {
                      setState(() {
                        //  widget.rowPeachBucket.rong = double.tryParse(value!=""?value:"0");
                      });
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(120, 40),
                          backgroundColor: Colors.blue,
                          textStyle: TextStyle(color: Colors.white),
                        ),
                        onPressed: () {
                          // widget.onChangedEdit(widget.rowPeachBucket);
                          Navigator.pop(context);
                        },
                        child: Text("Xác nhận")),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            fixedSize: Size(120, 40),
                            backgroundColor: Colors.orangeAccent),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Hủy")),
                  ],
                )
              ],
            ),
          );
        });
  }
}
