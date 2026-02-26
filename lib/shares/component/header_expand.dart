import 'dart:ffi';

import 'package:flutter/material.dart';
class HeaderExpand extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;
  final bool expand;
  const HeaderExpand({
    super.key,
    required this.title,
    required this.onPressed, required this.expand,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      height: 40,
      decoration: const BoxDecoration(
          color: Color.fromARGB(255, 172, 207, 236),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          )),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
           Text(title,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          IconButton(
              onPressed: () => onPressed(),
              icon:  Icon( expand ==true? Icons.arrow_drop_down_circle_outlined:Icons.arrow_drop_up_outlined)),
        ],
      ),
    );
  }
}