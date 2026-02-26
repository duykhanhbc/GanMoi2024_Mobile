import 'package:dichvucapnuoc/models/datatableworking_model.dart';
import 'package:flutter/material.dart';
class TableVolumeOfPlasticUsed extends StatelessWidget {
  final String title;
  final ValueChanged onChanged;
  final bool? enable  ;
  final DataTableWorking? value;

  const TableVolumeOfPlasticUsed({
    required this.title,
    required this.onChanged,
    this.enable = true,
    this.value ,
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
                flex: 3,
                child:  Container(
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
                    controller: TextEditingController(text: value?.valueBag!=null ? value?.valueBag?.toStringAsFixed(3): ""),
                    decoration: const InputDecoration(
                      border: InputBorder.none,

                    ),

                  ),
                ),




              ),
              Flexible(
                flex: 2,
                child:
                Container(
                    height: height,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        border: Border.all(width: 1)
                    ),
                    child: Text("Bao")
                ),


              ),
              Flexible(
                flex: 2,
                child:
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
                    controller: TextEditingController(text: value?.total!=null ? value?.total?.toStringAsFixed(3): ""),
                    decoration: const InputDecoration(
                      border: InputBorder.none,

                    ),

                  ),
                ),



              ),
              Flexible(
                flex: 2,
                child:
                Container(
                    height: height,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        border: Border.all(width: 1)
                    ),
                    child: Text("kg")
                ),


              ),




            ],
          ),

        ],
      ),
    );
  }
}
