import 'package:dichvucapnuoc/models/fullcontract_model.dart';
import 'package:dichvucapnuoc/shares/component/header_expand.dart';
import 'package:dichvucapnuoc/shares/component/row_text.dart';
import 'package:flutter/material.dart';

class CarViewSurvey extends StatefulWidget {
  final String title;
  final FullContractData constract;

  const CarViewSurvey(
      {required this.title, required this.constract, super.key});

  @override
  State<CarViewSurvey> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<CarViewSurvey> {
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
              RowText(
                  title: "Phí hồ sơ",
                  value: widget.constract!.contractFeeValue ?? ""),
              RowText(
                  title: "Kích thước ĐH",
                  value: widget.constract!.pipeSizeValue ?? ""),
              RowText(title: "DMA", value: widget.constract!.dmaCode ?? ""),
              RowText(
                  title: "Vị trí",
                  value: widget.constract!.streetFrontageValue ?? ""),
              RowText(
                  title: "Ống cái",
                  value: widget.constract!.defaultPipeValue == "true"
                      ? "Có ống cái"
                      : "Không có"),
              RowText(
                  title: "Cỡ ống",
                  value: widget.constract!.pipeTypeValue ?? ""),
              RowText(
                  title: "Xin phép",
                  value: widget.constract!.noNeedPermission ==true?"Không xin phép" :"Có xin phép"),

              RowText(
                  title: "Ghi Chú",
                  value: widget.constract!.pageSurveyNote ?? ""),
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
