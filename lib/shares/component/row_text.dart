import 'package:flutter/material.dart';
class RowText extends StatelessWidget {
  const RowText({super.key, required this.title, required this.value});
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: Row(
        children: [
          Flexible(
            flex: 2,
            child: Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 5),
                decoration: const BoxDecoration(
                    border: Border.fromBorderSide(BorderSide(width: 0.1))),
                child: Text(title)),
          ),
          Flexible(
            flex: 3,
            child: Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 5),
                decoration: const BoxDecoration(
                    border: Border.fromBorderSide(BorderSide(width: 0.1))),
                child: Text(value)),
          )
        ],
      ),
    );
  }
}