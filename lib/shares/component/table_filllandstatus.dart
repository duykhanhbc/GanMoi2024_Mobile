import 'package:dichvucapnuoc/models/datatableworking_model.dart';
import 'package:flutter/material.dart';
class TableFillLandStatus extends StatelessWidget {
  final String title;
  final ValueChanged onChanged;
  final bool? enable  ;
  final List<DataTableWorking>? values;
  final double? sum;
  const TableFillLandStatus({
    required this.title,

    required this.onChanged,
    this.enable = true,

    super.key, this.values,   this.sum=0,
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
                flex: 3,
                child: Column(
                  children: [
                    Container(
                      height: height,
                        alignment: Alignment.center,
                      decoration: BoxDecoration(
                        border: Border.all(width: 1)
                      ),
                        child: Text("Vị trí")
                    ),
                  ],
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
                    child: Text("L")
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
                    child: Text("B")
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
                    child: Text("h")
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
                flex: 3,
                child: Column(
                  children: [
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("Lắp đai")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("Lắp đai")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("Đường ống")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("Đường ống")),
                    Container(
                        height: height,
                        decoration: BoxDecoration(
                            border: Border.all(width: 1)
                        ),
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.only(left: 5),
                        child:  Text("Đường ống")),


                  ],
                ),
              ),
              Flexible(
                flex: 2,
                child: Column(
                  children: [
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 10),
                      child:  TextField(
                        textAlign: TextAlign.center,
                        obscureText: false,
                        onChanged: onChanged,
                        controller: TextEditingController(text: values?[0].l!=null ? values![0].l.toString(): ""),
                        decoration: const InputDecoration(
                          border: InputBorder.none,

                        ),

                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 10),
                      child:  TextField(
                        textAlign: TextAlign.center,
                        obscureText: false,
                        onChanged: onChanged,
                        controller: TextEditingController(text: values?[1].l!=null ? values![1].l.toString(): ""),
                        decoration: const InputDecoration(
                          border: InputBorder.none,

                        ),

                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 10),
                      child:  TextField(
                        textAlign: TextAlign.center,
                        obscureText: false,
                        onChanged: onChanged,
                        controller: TextEditingController(text: values?[2].l!=null ? values![2].l.toString(): ""),
                        decoration: const InputDecoration(
                          border: InputBorder.none,

                        ),

                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 10),
                      child:  TextField(
                        textAlign: TextAlign.center,
                        obscureText: false,
                        onChanged: onChanged,
                        controller: TextEditingController(text: values?[3].l!=null ? values![3].l.toString(): ""),
                        decoration: const InputDecoration(
                          border: InputBorder.none,

                        ),

                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 10),
                      child:  TextField(
                        textAlign: TextAlign.center,
                        obscureText: false,
                        onChanged: onChanged,
                        controller: TextEditingController(text: values?[4].l!=null ? values![4].l.toString(): ""),
                        decoration: const InputDecoration(
                          border: InputBorder.none,

                        ),

                      ),
                    ),


                  ],
                ),
              ),
              Flexible(
                flex: 2,
                child: Column(
                  children: [
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 10),
                      child:  TextField(
                        textAlign: TextAlign.center,
                        obscureText: false,
                        onChanged: onChanged,
                        controller: TextEditingController(text: values?[0].b!=null ? values![0].b.toString(): ""),
                        decoration: const InputDecoration(
                          border: InputBorder.none,

                        ),

                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 10),
                      child:  TextField(
                        textAlign: TextAlign.center,
                        obscureText: false,
                        onChanged: onChanged,
                        controller: TextEditingController(text: values?[1].b!=null ? values![1].b.toString(): ""),
                        decoration: const InputDecoration(
                          border: InputBorder.none,

                        ),

                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 10),
                      child:  TextField(
                        textAlign: TextAlign.center,
                        obscureText: false,
                        onChanged: onChanged,
                        controller: TextEditingController(text: values?[2].b!=null ? values![2].b.toString(): ""),
                        decoration: const InputDecoration(
                          border: InputBorder.none,

                        ),

                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 10),
                      child:  TextField(
                        textAlign: TextAlign.center,
                        obscureText: false,
                        onChanged: onChanged,
                        controller: TextEditingController(text: values?[3].b!=null ? values![3].b.toString(): ""),
                        decoration: const InputDecoration(
                          border: InputBorder.none,

                        ),

                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 10),
                      child:  TextField(
                        textAlign: TextAlign.center,
                        obscureText: false,
                        onChanged: onChanged,
                        controller: TextEditingController(text: values?[4].b!=null ? values![4].b.toString(): ""),
                        decoration: const InputDecoration(
                          border: InputBorder.none,

                        ),

                      ),
                    ),


                  ],
                ),
              ),
              Flexible(
                flex: 2,
                child: Column(
                  children: [
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 10),
                      child:  TextField(
                        textAlign: TextAlign.center,
                        obscureText: false,
                        onChanged: onChanged,
                        controller: TextEditingController(text: values?[0].h!=null ? values![0].h.toString(): ""),
                        decoration: const InputDecoration(
                          border: InputBorder.none,

                        ),

                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 10),
                      child:  TextField(
                        textAlign: TextAlign.center,
                        obscureText: false,
                        onChanged: onChanged,
                        controller: TextEditingController(text: values?[1].h!=null ? values![1].h.toString(): ""),
                        decoration: const InputDecoration(
                          border: InputBorder.none,

                        ),

                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 10),
                      child:  TextField(
                        textAlign: TextAlign.center,
                        obscureText: false,
                        onChanged: onChanged,
                        controller: TextEditingController(text: values?[2].h!=null ? values![2].h.toString(): ""),
                        decoration: const InputDecoration(
                          border: InputBorder.none,

                        ),

                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 10),
                      child:  TextField(
                        textAlign: TextAlign.center,
                        obscureText: false,
                        onChanged: onChanged,
                        controller: TextEditingController(text: values?[3].h!=null ? values![3].h.toString(): ""),
                        decoration: const InputDecoration(
                          border: InputBorder.none,

                        ),

                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.only(bottom: 10),
                      child:  TextField(
                        textAlign: TextAlign.center,
                        obscureText: false,
                        onChanged: onChanged,
                        controller: TextEditingController(text: values?[4].h!=null ? values![4].h.toString(): ""),
                        decoration: const InputDecoration(
                          border: InputBorder.none,

                        ),

                      ),
                    ),


                  ],
                ),
              ),
              Flexible(
                flex: 2,
                child: Column(
                  children: [
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      child:  Text(
                          values?[0].totalCount!=null ? values![0].totalCount!: ""
                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      child:  Text(
                          values?[1].totalCount!=null ? values![1].totalCount!: ""
                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      child:  Text(
                          values?[2].totalCount!=null ? values![2].totalCount!: ""
                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      child:  Text(
                          values?[3].totalCount!=null ? values![3].totalCount!: ""
                      ),
                    ),
                    Container(
                      height: height,
                      decoration: BoxDecoration(
                          border: Border.all(width: 1)
                      ),
                      alignment: Alignment.center,
                      child:  Text(
                          values?[4].totalCount!=null ? values![4].totalCount!: ""
                      ),
                    ),



                  ],
                ),
              ),



            ],
          ),
          Row(
            children: [
              Flexible(
                flex: 9,
                child:  Container(

                    decoration: BoxDecoration(
                        border: Border.all(width: 1)
                    ),
                    height: height,

                    alignment: Alignment.center,
                    padding: const EdgeInsets.only(left: 5),
                    child:  Text("Tổng lấp đất theo hiện trạng")),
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
