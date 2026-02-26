
import 'package:dichvucapnuoc/models/material_model.dart';
import 'package:dichvucapnuoc/screen/login/login_screen.dart';
import 'package:dichvucapnuoc/services/material_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class MaterialContrller extends GetxController{
    RxList<MaterialData> materials  = <MaterialData>[].obs;
    RxList<String> listProductName = <String>[].obs;
    RxList<String> listProductCode = <String>[].obs;

    @override
  void onInit() {

        super.onInit();
        getListMaterial();
    }

    getListMaterial(){
        MaterialService.getFullMaterial().then((value) {
            //  contractsModel = value;
            if(!value.error!){
                materials.value = value.result!;
                List<String> listName = [];
                List<String> listCode =[];
                materials.value.forEach((item){
                  listName.add(item.productName!);
                  listCode.add(item.productCode!);
                });
                listProductName.value = listName;
                listProductCode.value = listCode;
            }else{

            }
        });
    }

}