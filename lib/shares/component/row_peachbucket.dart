import 'package:dichvucapnuoc/constants/constant.dart';
import 'package:dichvucapnuoc/models/peachbucket_model.dart';
import 'package:dichvucapnuoc/screen/survey/survey_screen.dart';
import 'package:dichvucapnuoc/screen/working/working_screen.dart';
import 'package:dichvucapnuoc/shares/component/card_material_old.dart';
import 'package:dichvucapnuoc/shares/component/row_spiner.dart';
import 'package:dichvucapnuoc/shares/component/row_textfield.dart';
import 'package:flutter/material.dart';

class RowPeachBucket extends StatefulWidget {
  final PeachBucketRow rowPeachBucket;
  final ValueChanged<int> onChangedDelete;
  final ValueChanged<PeachBucketRow> onChangedEdit;
  final int posision;
  final bool? enableIcon;

  const RowPeachBucket(
      {super.key,
      required this.onChangedDelete,
      required this.onChangedEdit,
      required this.posision,
      required this.rowPeachBucket,
      this.enableIcon = true});

  @override
  State<RowPeachBucket> createState() => _RowPeachBucketState();
}

class _RowPeachBucketState extends State<RowPeachBucket> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 205, 221, 235),
      ),
      child: Row(
        children: [
          Flexible(
            flex: 3,
            child: Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 5),
                child: Text(convertTitle(widget.rowPeachBucket.type!))),
          ),
          Flexible(
              flex: 5,
              child: Container(
                alignment: Alignment.centerLeft,
                child: Text(widget.rowPeachBucket.textTure!),
              )),
          Flexible(
              flex: 3,
              child: Container(
                alignment: Alignment.centerLeft,
                child: Text(
                    "${widget.rowPeachBucket?.dai??"0"}x${widget.rowPeachBucket?.rong??"0"}x${widget.rowPeachBucket?.sau??"0"}"),
              )),
          widget.enableIcon ==true? Flexible(
            flex: 3,
            child: Row(
              children: [
                Flexible(
                  flex: 1,
                  child: IconButton(
                      onPressed: () => dialogEdit(), icon: const Icon(Icons.edit)),
                ),

                Flexible(
                    flex: 1,
                    child: IconButton(
                        onPressed: () => widget.onChangedDelete(widget.posision),
                        icon: const Icon(Icons.remove_circle))),
              ],
            ),
          ): Flexible(flex: 0,child: SizedBox(),)

        ],
      ),
    );
  }

  String convertTitle(String value) {
    if (value == "ong_cai") {
      return "Ống cái";
    } else if (value == "dau_noi") {
      return "Đấu nối";
    } else if (value == "lap_dat") {
      return "Lắp đai";
    } else if (value == "ong_nhanh") {
      return "Ống nhánh";
    } else if (value == "nha_dan") {
      return "Nhà dân";
    } else {
      return "";
    }
  }

  dialogEdit() {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Điều chỉnh phui đào: ${convertTitle(widget.rowPeachBucket.type!)}', style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold
            ),),
            scrollable: true,
            content: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowSpiner(
                    title: "Kết cấu",
                    values: Constant.roadTextures,
                    value: widget.rowPeachBucket.textTure,
                    onChanged: (value) {
                      setState(() {
                        widget.rowPeachBucket.textTure = value;
                      });
                    },
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowTextField(
                    title: "Dài",
                    value: widget.rowPeachBucket!.dai!.toString(),
                    inputType: TextInputType.number,
                    onChanged: (value) {
                      setState(() {
                        widget.rowPeachBucket.dai =
                            double.tryParse(value != "" ? value : "0");
                      });
                    },
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowTextField(
                    title: "Rộng",
                    value: widget.rowPeachBucket!.rong!.toString(),
                    inputType: TextInputType.number,
                    onChanged: (value) {
                      setState(() {
                        widget.rowPeachBucket.rong =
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
                    value: widget.rowPeachBucket!.sau!.toString(),
                    onChanged: (value) {
                      setState(() {
                        widget.rowPeachBucket.sau =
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
                          widget.onChangedEdit(widget.rowPeachBucket);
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
