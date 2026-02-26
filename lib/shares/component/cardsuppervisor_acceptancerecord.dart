import 'package:dichvucapnuoc/controls/suppervisor_controller.dart';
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

class CardSuppervisorAcceptanceRecord extends StatefulWidget {
  final String title;
  final bool? accept ;

  const CardSuppervisorAcceptanceRecord({super.key, required this.title, this.accept = false});

  @override
  State<CardSuppervisorAcceptanceRecord> createState() => _CardSuppervisorAcceptanceRecordState();
}

class _CardSuppervisorAcceptanceRecordState extends State<CardSuppervisorAcceptanceRecord> {
  SuppervisorController supperCtl = Get.find();
  bool expand = false;


  void changeExpand() {
    setState(() {
      expand = !expand;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: expand
          ? [
        HeaderExpand(
          onPressed: changeExpand,
          title: widget.title,
          expand: expand,
        ),
        Container(
          child: Column(
            children: [
              TableInstallInfomation(
                title: "Thông tin lắp đặt", onChanged:(value){},
                enable: false,
                data: supperCtl.dataWorkPage.value,
              ),
              TableCutstreet(
                  title: "Phui đào - Cắt mặt đường",  onChanged:(value){},
                values: supperCtl.dataTableCutStreet.value,
                sum: supperCtl.sumCutStreet.value,
                enable: false,
              ),
              TableDiggingUpRoad(
                title: "Đào đường - Đào bốc mặt đường KL= L x B x 0,1",
                onChanged:(value){},
                values: supperCtl.dataTableDiggingUp.value,
                sum: supperCtl.sumDiggingUp.value,
                enable: false,
              ),
              TableDigRoad(
                title: "Đào đường - Đào đường phui KL = L x B x h",
                values: supperCtl.dataTableDig.value,
                sum: supperCtl.sumDig.value,
                onChanged:(value){},
                enable: false,
              ),
              TableSpreadSandToPipe(
                title: "Tái lập - Trải cát lót ống KL= L x B x h",
                values: supperCtl.dataTableSpreadSandToPipe.value,
                sum: supperCtl.sumSpreadSandToPipe.value,
                onChanged:(value){},
                enable: false,
              ),
              TableVolumeOfPlasticUsed(
                title: "Tái lập - Khối lượng nhựa sử dụng tái lập tạm",
                value: supperCtl.dataTableVolumeOfPlasticUse.value,
                onChanged:(value){},
                enable: false,
              ),
              TableFillLandStatus(
                title: "Tái lập - Lấp đất theo hiện trạng KL= L x B x H",
                values: supperCtl.dataTableFillLandStatus.value,
                sum: supperCtl.sumTableFillLandStatus.value,
                onChanged:(value){},
                enable: false,
              ),
              TableTransportExcessSoil(
                title: "Xúc và vận chuyển đất thừa",
                sumDiggingUp:supperCtl.sumDiggingUp.value,
                sumFillLand: supperCtl.sumTableFillLandStatus.value,
                sumDig: supperCtl.sumDig.value,
                enable: false,
              ),
              SizedBox(
                height: 10,
              ),

            ],
          ),
        ),

      ]
          : [
        HeaderExpand(
          onPressed: changeExpand,
          title: widget.title,
          expand: expand,
        )
      ],
    );
  }
  dialogEdit(MaterialData material) {
    showDialog(
        context: context, builder: (context) {

      return AlertDialog(
        title: Text("Điều chỉnh vật tư"),
        scrollable: true,
        content: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 5),
              child: RowSpinerSearch(
                title: "Mã vật tư",
                values: supperCtl.materialCtl.listProductCode.value,
                value: material.productCode!,
                onChanged: (value) {
                  setState(() {
                    //    widget.rowPeachBucket.textTure = value;
                  });
                },),
            ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 5),
              child: RowSpinerSearch(
                title: "Tên vật tư",
                value: material.productName!,
                values: supperCtl.materialCtl.listProductName.value,

                onChanged: (value) {
                  setState(() {
                    //    widget.rowPeachBucket.textTure = value;
                  });
                },),
            ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 5),
              child: RowTextField(
                title: "Số lượng",
                value:  material.productQuantity!.toString(),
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

                    onPressed: ()  {

                      // widget.onChangedEdit(widget.rowPeachBucket);
                      Navigator.pop(context);
                    },
                    child: Text("Xác nhận")
                ),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(

                        fixedSize: Size(120, 40),
                        backgroundColor: Colors.orangeAccent

                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("Hủy")
                ),
              ],

            )

          ],
        ),
      );

    }
    );
  }
}
