import 'package:dichvucapnuoc/shares/component/header_expand.dart';
import 'package:flutter/material.dart';


class CardTechnicalDocument extends StatefulWidget {
  const CardTechnicalDocument({required this.title, super.key});
  final String title;

  @override
  State<CardTechnicalDocument> createState() => _CardTechnicalDocumentState();
}

class _CardTechnicalDocumentState extends State<CardTechnicalDocument> {
  bool expand = false;
  void changeExpand() {
    setState(() {
      expand = !expand;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: expand
          ? [
              HeaderExpand(
                onPressed: changeExpand,
                title: widget.title,
                expand: expand,
              ),
              Image.network(
                "https://tiwaco.com.vn/uploads/dhn1.jpg",
                fit: BoxFit.fitWidth,
                height: 250,
              ),
              Image.network(
                "https://online.dscons.vn/wp-content/uploads/2021/02/DSCons-SDNL-cap-nuoc.jpg",
                fit: BoxFit.fitWidth,
                height: 250,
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
