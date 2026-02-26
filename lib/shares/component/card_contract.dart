import 'package:flutter/material.dart';

import '../../models/contract_model.dart';

class CardContract extends StatelessWidget {
  const CardContract({
    required this.index,
    required this.item,
    required this.onPressed,
    this.isThiCong = false,
    super.key,
  });

  final int index;
  final ContractData? item;
  final VoidCallback onPressed;
  final bool? isThiCong;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: (index % 2) == 0
          ? const Color.fromARGB(255, 202, 244, 189)
          : const Color.fromARGB(255, 147, 243, 220),
      child: TextButton(
        onPressed: onPressed,
        child: Column(
          children: [
            Row(children: [
              const CircleAvatar(
                child: Icon(Icons.person),
              ),
              const SizedBox(
                width: 10,
              ),
              Text(
                item?.contractCode ?? "",
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Color.fromARGB(255, 84, 11, 230)),
              ),
              Container(
                child: Text(
                  " - ",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
              Text(statusContract(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: statusContractColor(),
                  )),
              Expanded(
                child: Align(
                    alignment: Alignment.topRight,
                    child: SizedBox(
                        height: 30,
                        child: Icon(
                          color: item?.contractIsTrouble == true
                              ? Colors.orange
                              : Colors.green,
                          Icons.assistant_photo_sharp,
                        ))),
              )
            ]),
            Row(children: [
              Text(
                "Họ tên: ",
                style: styleTextItem(),
              ),
              Flexible(
                child: Text(
                  '${item?.customerName}',
                  style: styleTextItemValue(),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ]),
            Row(children: [
              Text(
                "Địa chỉ: ",
                style: styleTextItem(),
              ),
              Flexible(
                child: Text(
                  '${item?.customerAddress}, ${item?.customerStreet}, ${item?.customerDistrict}',
                  style: styleTextItemValue(),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ]),
            Row(children: [
              Text(
                "Số điện thoại: ",
                style: styleTextItem(),
              ),
              Text(
                '${item?.customerPhone}',
                style: styleTextItemValue(),
              ),
            ]),
            Row(children: [
              Text(
                "Ngày tạo: ",
                style: styleTextItem(),
              ),
              Text(
                '${item?.createdAt}',
                style: styleTextItemValue(),
              ),
              const SizedBox(
                width: 20,
              ),
            ]),
          ],
        ),
      ),
    );
  }

  TextStyle styleTextItem() {
    return const TextStyle(
        fontWeight: FontWeight.bold,
        fontStyle: FontStyle.italic,
        fontSize: 14,
        color: Colors.black);
  }

  TextStyle styleTextItemValue() {
    return const TextStyle(
        fontWeight: FontWeight.bold,
        fontStyle: FontStyle.italic,
        fontSize: 14,
        color: Color.fromARGB(255, 84, 11, 230));
  }
  String statusContract(){
    String status = "";
    if(item?.contractIsTrouble ==true){
      status ="Trở ngại";
    }else{
      if(isThiCong == true){
        if(item?.constructionStatus =="Đã phân công"){
           if(item?.constructionResponsiblePerson !=null){
             status = "Phân công trách nhiệm";
           }else{
             status="Thực hiện";
           }
        }else{
          if(item?.constructionStatus =="Đã cập nhật thi công"){
            status = "Đã thi công";
          }else{
            status = "Chưa phân công";
          }

        }
      }else{
        status ="Bình thường";
      }
    }
    return status;
  }
  Color statusContractColor(){

    if(item?.contractIsTrouble ==true){
      return  Colors.deepOrange;
    }else{
      if(isThiCong == true){
        if(item?.constructionStatus =="Đã phân công"){
          if(item?.constructionResponsiblePerson !=null){
            //"Trách nhiệm"
            return  Colors.lightBlue[400]!;
          }else{
            //"Thực hiện"
            return  Colors.lightBlue[900]!;
          }
        }else{
          //"Chưa phân công"
          if(item?.constructionStatus =="Đã cập nhật thi công"){
            return  Colors.deepPurple;
          }else{
            return  Colors.black;
          }

        }
      }else{
        return  Colors.green;
      }
    }

  }
}
