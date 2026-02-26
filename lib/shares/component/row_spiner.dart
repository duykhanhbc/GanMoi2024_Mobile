import 'package:flutter/material.dart';
class RowSpiner extends StatefulWidget {
  final String title;
  final List<String> values;
  final ValueChanged onChanged;
  final String? value;

  const RowSpiner(
      {required this.title,
        required this.values,
        required this.onChanged,
        super.key,
         this.value =""
      });

  @override
  State<RowSpiner> createState() => _RowSpinerState();
}

class _RowSpinerState extends State<RowSpiner> {
  late String dropdownvalue;

  @override
  void initState() {
    super.initState();
    setState(() {
      if(widget.value!="") {
        dropdownvalue = widget.value!;
      }else{
        dropdownvalue = widget.values.first;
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

                    onChanged: (String? value) {
                      // This is called when the user selects an item.
                      setState(() {
                        dropdownvalue = value!;
                      });
                      widget.onChanged(value);
                    },
                    items: widget.values
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList())),
          )
        ],
      ),
    );
  }
}
