import 'package:flutter/material.dart';


import '../../models/budget.dart';
import 'header_expand.dart';

class CardBudget extends StatefulWidget {
  const CardBudget({required this.title, required this.budgets, super.key});
  final String title;
  final List<Budget> budgets;
  @override
  State<CardBudget> createState() => _CardBudgetState();
}

class _CardBudgetState extends State<CardBudget> {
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
              SizedBox(
                height: 250,
                child: ListView.builder(
                    itemCount: widget.budgets.length,
                    itemBuilder: (context, index) {
                      final item = widget.budgets[index];

                      return Container(
                        color: (item.id % 2) == 0
                            ? const Color.fromARGB(255, 211, 227, 206)
                            : const Color.fromARGB(255, 212, 244, 237),
                        child: TextButton(
                          onPressed: () {},
                          child: Column(
                            children: [
                              Row(children: [
                                Flexible(
                                  flex: 3,
                                  child: Row(children: [
                                    RichText(
                                        text: TextSpan(
                                            text: 'Vật tư: ',
                                            style: const TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold),
                                            children: [
                                          TextSpan(
                                            text: item.material,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.normal),
                                          )
                                        ])),
                                  ]),
                                ),
                                Flexible(
                                  flex: 2,
                                  child: Row(children: [
                                    RichText(
                                        text: TextSpan(
                                            text: 'Số lượng: ',
                                            style: const TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold),
                                            children: [
                                          TextSpan(
                                            text: item.quantity.toString(),
                                            style: const TextStyle(
                                                fontWeight: FontWeight.normal),
                                          ),
                                          TextSpan(
                                            text: item.unit.toString(),
                                            style: const TextStyle(
                                                fontWeight: FontWeight.normal),
                                          )
                                        ])),
                                  ]),
                                ),
                              ]),
                              Row(children: [
                                Flexible(
                                  flex: 3,
                                  child: Row(children: [
                                    RichText(
                                        text: TextSpan(
                                            text: 'Đơn giá: ',
                                            style: const TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold),
                                            children: [
                                          TextSpan(
                                            text: item.price.toString(),
                                            style: const TextStyle(
                                                fontWeight: FontWeight.normal),
                                          )
                                        ])),
                                  ]),
                                ),
                                Flexible(
                                  flex: 2,
                                  child: Row(children: [
                                    RichText(
                                        text: TextSpan(
                                            text: 'Thành tiền: ',
                                            style: const TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold),
                                            children: [
                                          TextSpan(
                                            text: item.money.toString(),
                                            style: const TextStyle(
                                                fontWeight: FontWeight.normal),
                                          )
                                        ])),
                                  ]),
                                ),
                              ])
                            ],
                          ),
                        ),
                      );
                    }),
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
