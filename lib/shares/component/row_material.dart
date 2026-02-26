import 'package:dichvucapnuoc/models/material_model.dart';

import 'package:flutter/material.dart';

class RowMaterial extends StatefulWidget {
  final MaterialData materialData;
  final ValueChanged<int> onChangedDelete;
  final ValueChanged<MaterialData> onChangedEdit;
  final int posision;
  final bool? enableIcon;

  const RowMaterial(
      {super.key,
      required this.posision,
      required this.onChangedDelete,
      required this.onChangedEdit,
      required this.materialData,
       this.enableIcon = true
      });

  @override
  State<RowMaterial> createState() => _RowMaterialState();
}

class _RowMaterialState extends State<RowMaterial> {
  @override
  void initState() {
    // TODO: implement initState

    // print("initState: ${materialData.productName}");
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 205, 221, 235),
      ),
      child: Row(
        children: [
          Flexible(
              flex: 1,
              child: Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 5),
                child: Text("${widget.posision + 1}"),
              )),
          Flexible(
              flex: 10,
              child: Column(
                children: [
                  Container(
                    height: 30,
                    width: double.maxFinite,
                    child: Row(
                      children: [
                        Flexible(
                          flex: 5,
                          child: Container(
                            alignment: Alignment.centerLeft,
                            child: Text("${widget.materialData.productCode}"),
                          ),
                        ),
                        Flexible(
                          flex: 1,
                          child: Container(
                            alignment: Alignment.centerLeft,
                            child: Text(
                                "SL: ${widget.materialData.productQuantity}"),
                          ),
                        ),
                        Flexible(
                          flex: 1,
                          child: Container(
                            alignment: Alignment.centerLeft,
                            child: Text("${widget.materialData.productUnit??""}"),
                          ),
                        )
                      ],
                    ),
                  ),
                  Container(
                    height: 30,
                    child: Row(
                      children: [
                        Container(
                          alignment: Alignment.centerLeft,
                          child: Text("${widget.materialData.productName}"),
                        )
                      ],
                    ),
                  )
                ],
              )),
          widget.enableIcon==true? Flexible(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  height: 30,
                  alignment: Alignment.center,
                  child: IconButton(
                      onPressed: () {
                        widget.onChangedEdit(widget.materialData);
                      },
                      icon: const Icon(
                        Icons.edit,
                        size: 25,
                      )),
                ),
                Container(
                  height: 30,
                  alignment: Alignment.center,
                  child: IconButton(
                      onPressed: () {
                        widget.onChangedDelete(widget.posision);
                      },
                      icon: const Icon(
                        Icons.remove_circle,
                        size: 25,
                      )),
                )
              ],
            ),
          ): SizedBox(),
        ],
      ),
    );
  }
}
