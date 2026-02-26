import 'package:dichvucapnuoc/models/materialinfor_model.dart';
import 'package:dichvucapnuoc/shares/component/header_expand.dart';
import 'package:dichvucapnuoc/shares/component/row_material.dart';
import 'package:flutter/material.dart';


class CardMaterialOld extends StatefulWidget {
  final String title;
  final List<MaterialInfoModel> materials;
  const CardMaterialOld({super.key, required this.title, required this.materials});

  @override
  State<CardMaterialOld> createState() => _CardMaterialOldState();
}

class _CardMaterialOldState extends State<CardMaterialOld> {
   bool expand = false;
  void changeExpand() {
    
    setState(() {
      expand = !expand;
    });
  }
  @override
  Widget build(BuildContext context) {
      
    return    
    
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: expand?  [
        HeaderExpand(
        onPressed: changeExpand,
        title: widget.title,
          expand: expand,
        ),
         SizedBox(
                      height: 20.0*widget.materials.length,               
                      child: 
                         ListView.builder(
                            itemCount: widget.materials.length,
                            itemBuilder: (context, index) {
                              final item = widget.materials[index]; 
                            
                              return Text("");
                            }),
                      
                    ),
        ]:[HeaderExpand(
        onPressed: changeExpand,
        expand: expand,
        title: widget.title,)],
    
    );
  }
}
