import 'package:dichvucapnuoc/controls/working_controller.dart';
import 'package:dichvucapnuoc/models/fullcontract_model.dart';
import 'package:dichvucapnuoc/services/api_service.dart';
import 'package:dichvucapnuoc/shares/component/header_expand.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class CardDrawtechnical extends StatefulWidget {
  final String title;
  final String? fileDigUrl;
  final String? fileType;

  const CardDrawtechnical(
      {super.key, required this.title, this.fileDigUrl, this.fileType});

  @override
  State<CardDrawtechnical> createState() => _CardDrawtechnicalState();
}

class _CardDrawtechnicalState extends State<CardDrawtechnical> {
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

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
              widget.fileDigUrl == ""
                  ? Container(
                      margin: EdgeInsets.only(top: 10),
                      alignment: Alignment.center,
                      child: Text(
                        "Không có bản vẽ",
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    )
                  : widget.fileType == "application/pdf"
                      ? Container(
                          height: 600,
                          child: SfPdfViewer.network(
                            '${ApiService.baseUrlImage}${widget.fileDigUrl}',
                            key: _pdfViewerKey,
                          ),
                        )
                      : Container(
                          child: Image.network(
                              '${ApiService.baseUrlImage}${widget.fileDigUrl}')),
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
