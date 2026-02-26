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

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardMaterial extends StatefulWidget {
  final String title;
  final bool? enableAdd;

  const CardMaterial({
    super.key,
    required this.title, this.enableAdd = false,
  });

  @override
  State<CardMaterial> createState() => _CardMaterialState();
}

class _CardMaterialState extends State<CardMaterial> {
  WorkingController workingCtl = Get.find();
  bool expand = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (workingCtl.listMaterialSurey.value.length == 0) {
      setState(() {
        expand = true;
      });
    }
  }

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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                height: 40,
                decoration: const BoxDecoration(
                    color: Color.fromARGB(255, 172, 207, 236),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    )),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(widget.title,
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold)),
                    Row(
                      children: [
                        widget.enableAdd==true? IconButton(
                            onPressed: () {
                              showDialogAddMaterial();
                            },
                            icon: const Icon(Icons.add_box)):SizedBox(),
                        IconButton(
                            onPressed: () {
                              workingCtl.showDialogMaterialDefault(context);
                            },
                            icon: const Icon(Icons.credit_card)),
                        IconButton(
                            onPressed: () => changeExpand(),
                            icon:  Icon( expand ==true? Icons.arrow_drop_down_circle_outlined:Icons.arrow_drop_up_outlined)),
                      ],
                    )
                  ],
                ),
              ),
              Obx(
                () => Container(
                  height: workingCtl.listMaterialSurey.value.length * 60,
                  child: ListView.builder(
                    itemCount: workingCtl.listMaterialSurey.value.length,
                    itemBuilder: (BuildContext context, int index) {
                      return RowMaterial(
                        onChangedEdit: (value) {
                          showDialogEditMaterial(value,index);
                        },
                        onChangedDelete: workingCtl.onChangeDeleteMaterial,

                        materialData: workingCtl.listMaterialSurey.value[index],
                        posision: index,
                      );
                    },
                  ),
                ),
              ),
            ]
          : [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 40,
          decoration: const BoxDecoration(
              color: Color.fromARGB(255, 172, 207, 236),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              )),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(widget.title,
                  style: const TextStyle(
                      fontSize: 17, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  IconButton(
                      onPressed: (){

                        workingCtl.showDialogMaterialDefault(context);
                        setState(() {
                          expand = true;
                        });

                      },
                      icon: const Icon(Icons.credit_card)),
                  IconButton(
                      onPressed: () => changeExpand(),
                      icon:  Icon( expand ==true? Icons.arrow_drop_down_circle_outlined:Icons.arrow_drop_up_outlined)),
                ],
              )
            ],
          ),
        ),
            ],
    );
  }
  showDialogAddMaterial() {
    workingCtl.materialData.value = MaterialData(
        productQuantity: 1,
        productCode:   workingCtl.materialCtl.listProductCode.first,
        productName: workingCtl.materialCtl.listProductName.value.first
    );
    String productQuantity =  workingCtl.materialData.value.productQuantity!.toString();
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Thêm vật tư"),
            scrollable: true,
            content: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: Obx(
                        () => RowSpinerSearch(
                      title: "Mã vật tư",
                      values: workingCtl.materialCtl.listProductCode.value,
                      value: workingCtl.materialData.value.productCode!,
                      onChanged: (value) {
                        workingCtl.materialData.value= workingCtl.materialCtl.materials.value
                            .firstWhere((item) => item.productCode! == value);

                      },
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: Obx(
                        () => RowSpinerSearch(
                      title: "Tên vật tư",
                      value: workingCtl.materialData.value.productName??"",
                      values: workingCtl.materialCtl.listProductName.value,
                      onChanged: (value) {
                        workingCtl.materialData.value = workingCtl.materialCtl.materials.value
                            .firstWhere((item) => item.productName! == value);

                      },
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowTextField(
                    title: "Số lượng",
                    value: productQuantity,
                    inputType: TextInputType.number,
                    onChanged: (value) {
                      setState(() {
                        productQuantity = value;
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
                          workingCtl.materialData.value.productQuantity = double.tryParse( productQuantity);
                          workingCtl.onChangeAddMaterial();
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
  showDialogEditMaterial(MaterialData material, int index) {
    workingCtl.materialData.value = material;
    String productQuantity = material.productQuantity!.toString();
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
                  child: Obx(
                        () => RowSpinerSearch(
                      title: "Mã vật tư",
                      values: workingCtl.materialCtl.listProductCode.value,
                      value: workingCtl.materialData.value.productCode!,
                      onChanged: (value) {
                        var dataFind = workingCtl.materialCtl.materials.value
                            .firstWhere((item) => item.productCode! == value);
                        workingCtl.materialData.value = dataFind;
                      },
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: Obx(
                        () => RowSpinerSearch(
                      title: "Tên vật tư",
                      value: workingCtl.materialData.value.productName!,
                      values: workingCtl.materialCtl.listProductName.value,
                      onChanged: (value) {
                        var dataFind = workingCtl.materialCtl.materials.value
                            .firstWhere((item) => item.productName! == value);
                        workingCtl.materialData.value = dataFind;
                      },
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowTextField(
                    title: "Số lượng",
                    value: productQuantity,
                    inputType: TextInputType.number,
                    onChanged: (value) {
                      setState(() {
                        productQuantity = value;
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
                          workingCtl.materialData.value.productQuantity = double.tryParse( productQuantity);
                          workingCtl.onChangeEditMaterial(index);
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
