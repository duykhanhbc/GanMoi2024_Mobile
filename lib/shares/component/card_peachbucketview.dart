import 'package:dichvucapnuoc/controls/working_controller.dart';
import 'package:dichvucapnuoc/models/peachbucket_model.dart';
import 'package:dichvucapnuoc/shares/component/header_expand.dart';
import 'package:dichvucapnuoc/shares/component/row_peachbucket.dart';
import 'package:dichvucapnuoc/shares/component/row_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class CardPeachBucketView extends StatefulWidget {
  final String title;
  final List<PeachBucketRow> listData;
  const CardPeachBucketView({super.key, required this.title, required this.listData});

  @override
  State<CardPeachBucketView> createState() => _CardPeachBucketViewState();
}

class _CardPeachBucketViewState extends State<CardPeachBucketView> {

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
          height: widget.listData.length * 50,
          child: ListView.builder(
              itemCount: widget.listData.length,
              itemBuilder: (BuildContext context, int index) {
                return RowPeachBucket(

                  rowPeachBucket: widget.listData[index],
                  posision: index,
                  onChangedEdit:(value){},
                 // onChangedAdd: (value){},
                  onChangedDelete: (value){},
                  enableIcon: false,
                );
              }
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
