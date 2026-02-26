import 'package:dichvucapnuoc/models/datatableworking_model.dart';
import 'package:flutter/material.dart';
class TableCutstreet extends StatelessWidget {
  final String title;
  final ValueChanged onChanged;
  final bool? enable  ;
  final List<DataTableWorking>? values;
  final double? sum;

  const TableCutstreet({
    required this.title,
    required this.onChanged,
    this.enable = true,
    this.values ,
    this.sum=0,
    super.key,
  });



  @override
  Widget build(BuildContext context) {
    double height = 40;

    return Container(

      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 205, 221, 235),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.only(left: 10),
            alignment: Alignment.centerLeft,
            child: Text(title, style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold
            ),),
          ),
          Row(
            children: [
              Flexible(
                flex: 1,
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(width: 1)
                      ),
                        height: height,

                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("1")),
                    Container(
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        height: height,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("2")),
                    Container(
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        height: height,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("3")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("4")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("5")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("6")),
                  ],
                ),
              ),
              Flexible(
                flex: 2,
                child: Column(
                  children: [
                    Container(
                        height: height*3,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("Lắp đặt")),
                    Container(
                        height: height*3,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("Ống nhánh")),

                  ],
                ),
              ),
              Flexible(
                flex: 4,
                child: Column(
                  children: [
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("Bê tông nhựa")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("Bê tông xi măng")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("Lề bê tông xi măng")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("Bê tông nhựa")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("Bê tông xi măng")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("Lề bê tông xi măng")),
                  ],
                ),
              ),
              Flexible(
                flex: 2,
                child: Column(
                  children: [
                    Container(
                      height: height,
                      padding: enable==true? EdgeInsets.only(bottom: 10, top: 5, left: 5, right: 5):EdgeInsets.only() ,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      child: Text(values?[0].totalCount ?? "",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: enable==true? EdgeInsets.only(bottom: 10, top: 5, left: 5, right: 5):EdgeInsets.only() ,

                      child: Text(values?[1].totalCount ?? "",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: enable==true? EdgeInsets.only(bottom: 10, top: 5, left: 5, right: 5):EdgeInsets.only() ,

                      child: Text(values?[2].totalCount ?? "",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: enable==true? EdgeInsets.only(bottom: 10, top: 5, left: 5, right: 5):EdgeInsets.only() ,

                      child: Text(values?[3].totalCount ?? "",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: enable==true? EdgeInsets.only(bottom: 10, top: 5, left: 5, right: 5):EdgeInsets.only() ,

                      child: Text(values?[4].totalCount ?? "",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: enable==true? EdgeInsets.only(bottom: 10, top: 5, left: 5, right: 5):EdgeInsets.only() ,

                      child: Text(values?[5].totalCount ?? "",
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  ],
                ),
              ),



            ],
          ),
          Row(
            children: [
              Flexible(
                flex: 7,
                child:  Container(

                    decoration: BoxDecoration(
                        border: Border.all(width: 1)
                    ),
                    height: height,

                    alignment: Alignment.center,
                    padding: const EdgeInsets.only(left: 5),
                    child:  Text("Cắt đường")),
              ),
              Flexible(
                flex: 2,
                child: Container(

                    decoration: BoxDecoration(
                        border: Border.all(width: 1)
                    ),
                    height: height,

                    alignment: Alignment.center,
                    padding: const EdgeInsets.only(left: 5),
                    child:  Text(sum.toString(), style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17
                    ),),
                )
              ),
            ],
          )
        ],
      ),
    );
  }
}
