import 'package:dichvucapnuoc/models/fullcontract_model.dart';
import 'package:dichvucapnuoc/shares/component/header_expand.dart';
import 'package:dichvucapnuoc/shares/component/row_text.dart';
import 'package:dichvucapnuoc/shares/formats/date.dart';
import 'package:flutter/material.dart';


class CarCustomer extends StatefulWidget {
  const CarCustomer({required this.title, required this.constract, super.key});

  final String title;
  final FullContractData constract;

  @override
  State<CarCustomer> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<CarCustomer> {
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
                  title: "Loại hợp đồng",
                  value: widget.constract!.contractType ?? ""),
              RowText(
                  title: "Mã hồ sơ",
                  value: widget.constract!.contractCode ?? ""),
              RowText(
                  title: "Mã danh bạ",
                  value: widget.constract!.bookCode ?? ""),
              RowText(
                  title: "Họ tên khách hàng",
                  value: widget.constract!.customerName ?? ""),
            RowText(
            title: "Số nhà",
            value:
            '${widget.constract!.customerAddress}'),
              RowText(
                  title: "Địa chỉ",
                  value:
                      '${widget.constract!.customerStreet}'),
              RowText(
                  title: "Phường/Quận",
                  value:
                      '${widget.constract!.customerTown}, ${widget.constract!.customerDistrict}'),
              RowText(
                  title: "Điện thoại",
                  value: widget.constract!.customerPhone ?? ""),
        RowText(
            title: "Mục đích",
            value: widget.constract!.contractPurposeValue ?? ""),
        RowText(
            title: "Định mức",
            value: widget.constract!.pageCirculationQuota ?? ""),
        RowText(
            title: "Giá biểu",
            value: widget.constract!.pageCirculationPriceList ?? ""),
        RowText(
            title: "Ngày tạo",
            value: AppDateFormat.convertStringToString(type: AppDateFormat.UTC, value: widget.constract!.createdAt ?? "") ),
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
