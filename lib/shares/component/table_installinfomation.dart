import 'package:dichvucapnuoc/models/ListModel.dart';
import 'package:dichvucapnuoc/models/workpage_model.dart';
import 'package:dichvucapnuoc/shares/component/row_textfield.dart';
import 'package:flutter/material.dart';
class TableInstallInfomation extends StatelessWidget {
  final String title;
  final ValueChanged<ListModel> onChanged;
  final bool? enable  ;
  final String? value;
  final DataWorkPage? data;

  const TableInstallInfomation({
    required this.title,
    required this.onChanged,
    this.enable = true,
    this.value ="111",
    super.key,
    this.data,
  });



  @override
  Widget build(BuildContext context) {
    double height = 40;

    return Container(

      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 205, 221, 235),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.only(left: 10),
            alignment: Alignment.centerLeft,
            child: Text(title, style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold
            ),),
          ),
          Container(
            child: Column(
              children: [
                RowTextField(title: "Hiệu đồng hồ", inputType: TextInputType.text,
                  value: data?.dhnCode,
                  onChanged: (value) {
                    onChanged(
                      ListModel(label: "dhnCode", value: value)
                    );
                  },),
                RowTextField(title: "Cỡ Đồng hồ", inputType: TextInputType.text,
                  value: data?.dhnSize,
                  onChanged: (value) {
                    onChanged(
                        ListModel(label: "dhnSize", value: value)
                    );
                  },),

                RowTextField(title: "Số (nắp hoặc thân", inputType: TextInputType.text,
                  value: data?.flowmeterCode,
                  onChanged: (value) {
                    onChanged(
                        ListModel(label: "flowmeterCode", value: value)
                    );
                  },),
                RowTextField(title: "Đơn vị kiểm định:", inputType: TextInputType.text,
                  value: data?.verifyUnit,
                  onChanged: (value) {
                    onChanged(
                        ListModel(label: "verifyUnit", value: value)
                    );
                  },),
                RowTextField(title: "Ngày kiểm định:", inputType: TextInputType.text,
                  value: data?.verifyDate,
                  onChanged: (value) {
                    onChanged(
                        ListModel(label: "verifyDate", value: value)
                    );
                  },),
                RowTextField(title: "Chỉ số ĐHN lúc gắn:", inputType: TextInputType.text,
                  value: data?.dhnIndexNew,
                  onChanged: (value) {
                    onChanged(
                        ListModel(label: "dhnIndexNew", value: value)
                    );
                  },),
                RowTextField(title: "Chỉ số ĐHN lúc gỡ:", inputType: TextInputType.text,
                  value: data?.dhnIndexOld,
                  onChanged: (value) {
                    onChanged(
                        ListModel(label: "dhnIndexOld", value: value)
                    );
                  },),
                RowTextField(title: "Chỉ mặt số ĐHN:", inputType: TextInputType.text,
                  value: data?.dhnStatusLead,
                  onChanged: (value) {
                    onChanged(
                        ListModel(label: "dhnStatusLead", value: value)
                    );
                  },),
                RowTextField(title: "Bấm chì ngày:", inputType: TextInputType.text,
                  value: data?.dhnSetLead,
                  onChanged: (value) {
                    onChanged(
                        ListModel(label: "dhnSetLead", value: value)
                    );
                  },),
              ],
            ),
          )

        ],
      ),
    );
  }
}
