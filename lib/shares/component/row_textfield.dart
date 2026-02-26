import 'package:flutter/material.dart';
class RowTextField extends StatelessWidget {
   final String title;
  final TextInputType inputType;
  final ValueChanged onChanged;
  final bool? enable  ;
  final String? value;

  const RowTextField({
    required this.title,
    required this.inputType,
    required this.onChanged,
   this.enable = true,
    this.value ="",
    super.key,
  });



  @override
  Widget build(BuildContext context) {

    return Container(
     height: value ==""?50:null,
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
                child:  Text(title)),
          ),
          Flexible(
              flex: 3,
              child: Container(
                alignment: Alignment.centerLeft,

              
                child:  enable ==true ? TextField(
                  obscureText: false,
                  keyboardType:  inputType,
                  onChanged: onChanged,
                  maxLines: 4,
                  minLines: 1,
                  controller: TextEditingController(text: value ?? ""),
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  
                  ),
                ): Container(
                  margin: EdgeInsets.symmetric(horizontal: 10),
                  child: Text(value ?? "",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ))
        ],
      ),
    );
  }
}
