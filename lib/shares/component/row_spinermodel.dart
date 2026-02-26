import 'package:dichvucapnuoc/models/ListModel.dart';
import 'package:flutter/material.dart';
class RowSpinerModel extends StatefulWidget {
  final String title;
  final List<ListModel> items;
  final ValueChanged<ListModel> onChanged;
  final String? lable;

  const RowSpinerModel(
      {required this.title,
        required this.items,
        required this.onChanged,
        super.key,
         this.lable =""
      });

  @override
  State<RowSpinerModel> createState() => _RowSpinerModelState();
}

class _RowSpinerModelState extends State<RowSpinerModel> {
  late String dropdownvalue;

  @override
  void initState() {
    print(widget.items!);
    print(widget.items[0]!);
    super.initState();
    setState(() {
      if(widget.lable!="") {
        dropdownvalue = widget.lable!;
      }else{
        dropdownvalue = widget.items.first.label;
      }
    });

  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 205, 221, 235),
      ),
      child: Row(
        children: [
          Flexible(
            flex: 2,
            child: Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 5),
                child: Text(widget.title)),
          ),
          Flexible(
            flex: 3,
            child: Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 5, right: 5),
                child: DropdownButton<String>(
                    value: dropdownvalue,
                    isExpanded: true,
                    elevation: 5,
                    style: const TextStyle(color: Colors.black),

                    onChanged: (String? lable) {
                      // This is called when the user selects an item.
                      setState(() {
                        dropdownvalue = lable!;
                      });
                      ListModel res = widget.items.firstWhere((item)=> item.label == lable);
                      widget.onChanged(res);
                    },
                    items: widget.items
                        .map<DropdownMenuItem<String>>((ListModel item) {
                      return DropdownMenuItem<String>(
                        value: item.label,
                        child: Text(item.label),
                      );
                    }).toList())),
          )
        ],
      ),
    );
  }
}
