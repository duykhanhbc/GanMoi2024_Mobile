import 'package:dichvucapnuoc/constants/constant.dart';
import 'package:dichvucapnuoc/controls/working_controller.dart';
import 'package:dichvucapnuoc/models/peachbucket_model.dart';
import 'package:dichvucapnuoc/shares/component/header_expand.dart';
import 'package:dichvucapnuoc/shares/component/row_peachbucket.dart';
import 'package:dichvucapnuoc/shares/component/row_spiner.dart';
import 'package:dichvucapnuoc/shares/component/row_text.dart';
import 'package:dichvucapnuoc/shares/component/row_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class CardPeachBucket extends StatefulWidget {
  final String title;
  final bool? enableAdd ;
  const CardPeachBucket({super.key, required this.title, this.enableAdd = false});

  @override
  State<CardPeachBucket> createState() => _CardPeachBucketState();
}

class _CardPeachBucketState extends State<CardPeachBucket> {
  WorkingController workingCtl = Get.find();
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
                  widget.enableAdd ==true? IconButton(
                      onPressed: () {
                        showDialogPeachBucket();

                      },
                      icon: const Icon(Icons.add_box)):SizedBox(),
                  IconButton(
                      onPressed: () => changeExpand(),
                      icon:  Icon( expand ==true? Icons.arrow_drop_down_circle_outlined:Icons.arrow_drop_up_outlined)),
                ],
              )
            ],
          ),
        ),
        Obx(()=>  Container(
          height: workingCtl.listTextureInit.value.length * 50,
          child: ListView.builder(
              itemCount: workingCtl.listTextureInit.value.length,
              itemBuilder: (BuildContext context, int index) {
                return RowPeachBucket(
                  rowPeachBucket: workingCtl.listTextureInit.value[index],
                  posision: index,
                  onChangedEdit:   (value){
                    workingCtl.onChangeEditPeachBucket(value, index);
                  },
                 // onChangedAdd: workingCtl.onChangeAddPeachBucket,
                  onChangedDelete: workingCtl.onChangeDeletePeachBucket,
                );
              }
              ),
          )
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

  showDialogPeachBucket() {
    PeachBucketRow typeAdd = PeachBucketRow(
        sau: 0,
        rong: 0,
        dai: 0,
        textTure: "",
        type: "Ống cái"
    );
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Thêm phui đào"),
            scrollable: true,
            content: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowSpiner(
                    title: "Phui đào",
                    values: Constant.peachBucket,
                    value: typeAdd.type,
                    onChanged: (value) {
                      setState(() {
                        typeAdd.type = value;
                      });
                    },
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowSpiner(
                    title: "Kết cấu",
                    values: Constant.roadTextures,
                    value: typeAdd.textTure,
                    onChanged: (value) {
                      setState(() {
                        typeAdd.textTure = value;
                      });
                    },
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowTextField(
                    title: "Dài",
                    value: typeAdd.dai!.toString(),
                    inputType: TextInputType.number,
                    onChanged: (value) {
                      setState(() {
                        typeAdd.dai =
                            double.tryParse(value != "" ? value : "0");
                      });
                    },
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowTextField(
                    title: "Rộng",
                    value: typeAdd.rong!.toString(),
                    inputType: TextInputType.number,
                    onChanged: (value) {
                      setState(() {
                        typeAdd.rong =
                            double.tryParse(value != "" ? value : "0");
                      });
                    },
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowTextField(
                    title: "Sâu",
                    inputType: TextInputType.number,
                    value:typeAdd.sau!.toString(),
                    onChanged: (value) {
                      setState(() {
                        typeAdd.sau =
                            double.tryParse(value != "" ? value : "0");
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
                          workingCtl.onChangeAddPeachBucket(typeAdd);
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
