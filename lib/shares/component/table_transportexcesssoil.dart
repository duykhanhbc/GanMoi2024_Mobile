import 'package:dichvucapnuoc/models/datatableworking_model.dart';
import 'package:flutter/material.dart';
class TableTransportExcessSoil extends StatelessWidget {
  final String title;
  final bool? enable  ;
  final double? sumDiggingUp;
  final double? sumDig;
  final double? sumFillLand;

  const TableTransportExcessSoil({
    required this.title,


    this.enable = true,

    super.key, this.sumDiggingUp=0, this.sumDig=0, this.sumFillLand=0,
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
                        height: height,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        child: Text("STT")
                    ),
                  ],
                ),
              ),
              Flexible(
                flex: 4,
                child: Column(
                  children: [
                    Container(
                      height: height,
                        alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: Border.all(width: 1)
                      ),
                        child: Text("Tên công việc")
                    ),
                  ],
                ),
              ),
              Flexible(
                flex: 1,
                child: Container(
                    height: height,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        border: Border.all(width: 1)
                    ),
                    child: Text("ĐVT")
                ),
              ),

              Flexible(
                flex: 2,
                child: Container(
                    height: height,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        border: Border.all(width: 1)
                    ),
                    child: Text("KL")
                ),
              )
            ],
          ),
          Row(
            children: [
              Flexible(
                flex: 1,
                child: Column(
                  children: [
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("1")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("2")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("3")),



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
                        child:  Text("Đào bốc mặt đường")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("Lấp đất theo hiện trạng")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("Đào đường phui")),



                  ],
                ),
              ),
              Flexible(
                flex: 1,
                child: Column(
                  children: [
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("m3")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("m3")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("m3")),



                  ],
                ),
              ),
              Flexible(
                flex: 2,
                child: Column(
                  children: [
                 Container(
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      height: height,

                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(left: 5),
                      child:  Text(sumDiggingUp!.toStringAsFixed(3), style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold
                      ),),
                    ),
                  Container(
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      height: height,

                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(left: 5),
                      child:  Text(sumFillLand!.toStringAsFixed(3), style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold
                      ),),
                    ),
                   Container(
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      height: height,

                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(left: 5),
                      child:  Text(sumDig!.toStringAsFixed(3), style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold
                      ),),
                    ),



                  ],
                ),
              ),



            ],
          ),
          Row(
            children: [
              Flexible(
                flex: 6,
                child:  Container(

                    decoration: BoxDecoration(
                        border: Border.all(width: 1)
                    ),
                    height: height,

                    alignment: Alignment.center,
                    padding: const EdgeInsets.only(left: 5),
                    child:  Text("Tổng cộng m3")),
              ),
              Flexible(
                flex: 2,
                child:  Container(
                  decoration: BoxDecoration(
                      border: Border.all(width: 1)
                  ),
                  height: height,

                  alignment: Alignment.center,
                  padding: const EdgeInsets.only(left: 5),
                  child:  Text((sumDiggingUp!+sumDig!+sumFillLand!)!.toStringAsFixed(3), style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold
                  ),),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
