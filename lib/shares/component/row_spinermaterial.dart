import 'package:dichvucapnuoc/models/material_model.dart';
import 'package:flutter/material.dart';
class RowSpinerMaterial extends StatefulWidget {
  final String typeDropDownValue;
  final String title;
  final List<MaterialData> values;
  final ValueChanged onChanged;
  final String value;

  const RowSpinerMaterial(
      {required this.title,
        required this.values,
        required this.onChanged,
        super.key, required this.typeDropDownValue, required this.value});

  @override
  State<RowSpinerMaterial> createState() => _RowSpinerMaterialState();
}

class _RowSpinerMaterialState extends State<RowSpinerMaterial> {
  late String dropdownvalue;

  @override
  void initState() {
    super.initState();
   setState(() {
     dropdownvalue = widget.value;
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
                    elevation: 10,
                    style: const TextStyle(color: Colors.black),
                    underline: Container(
                      height: 1,
                      color: const Color.fromARGB(255, 56, 53, 65),
                    ),
                    onChanged: (String? value) {
                      // This is called when the user selects an item.
                      setState(() {
                        dropdownvalue = value!;
                      });
                      widget.onChanged(value);
                    },
                    items: widget.values
                        .map<DropdownMenuItem<String>>((MaterialData value) {
                      return DropdownMenuItem<String>(
                        value:  widget.typeDropDownValue =="product_name" ?value.productName:value.productCode,
                        child: Text(widget.typeDropDownValue =="product_name" ?value.productName!:value.productCode!),
                      );
                    }).toList())),
          )
        ],
      ),
    );
  }
}
