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

class CardMaterialView extends StatefulWidget {
  final String title;
  final List<MaterialData> listData;


  const CardMaterialView(
      {super.key,
      required this.title,
      g,
      required this.listData,
      });

  @override
  State<CardMaterialView> createState() => _CardMaterialViewState();
}

class _CardMaterialViewState extends State<CardMaterialView> {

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
                  height: widget.listData.length * 60,
                  child: ListView.builder(
                    itemCount: widget.listData.length,
                    itemBuilder: (BuildContext context, int index) {
                      return RowMaterial(
                        onChangedEdit: (value) { },
                        onChangedDelete: (value){},
                        materialData:  widget.listData[index],
                        posision: index,
                        enableIcon: false,
                      );
                    },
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


}
