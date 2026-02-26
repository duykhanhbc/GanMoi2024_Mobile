import 'dart:convert';
import 'dart:io';

import 'package:dichvucapnuoc/constants/constant.dart';
import 'package:dichvucapnuoc/controls/login_controller.dart';
import 'package:dichvucapnuoc/controls/user_controller.dart';
import 'package:dichvucapnuoc/models/contract_model.dart';
import 'package:dichvucapnuoc/models/datatableworking_model.dart';
import 'package:dichvucapnuoc/models/fullcontract_model.dart';
import 'package:dichvucapnuoc/models/material_model.dart';
import 'package:dichvucapnuoc/models/materialsurvey_model.dart';
import 'package:dichvucapnuoc/models/peachbucket_model.dart';
import 'package:dichvucapnuoc/models/supervisor_model.dart';
import 'package:dichvucapnuoc/models/workpage_model.dart';
import 'package:dichvucapnuoc/screen/login/login_screen.dart';
import 'package:dichvucapnuoc/screen/supervisor/suppervisor_screen.dart';
import 'package:dichvucapnuoc/services/contracts_service.dart';
import 'package:dichvucapnuoc/services/supervisor_service.dart';
import 'package:dichvucapnuoc/services/workpage_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import 'material_controller.dart';
class SuppervisorController extends GetxController {
  RxBool isLoading = false.obs;
  LoginController loginCtl = Get.find();
  MaterialContrller materialCtl = Get.find();
  UserController userCtl = Get.find();
  RxList<ContractData> listContract = <ContractData>[].obs;
  List<ContractData> listContractSave = <ContractData>[];
  Rx<FullContractData> contractSelect = FullContractData().obs;
  RxList<PeachBucketRow> listTextureInit = <PeachBucketRow>[].obs;
  RxList<MaterialData> listMaterialSurey = <MaterialData>[].obs;
  Rx<DataWorkPage> dataWorkPage = DataWorkPage().obs;
  RxList<DataTableWorking> dataTableCutStreet = <DataTableWorking>[].obs;
  RxDouble sumCutStreet = 0.0.obs;
  Rx<SupperVisorModel> dataSupperVisor = SupperVisorModel(
    tracking_number: 8,
  ).obs;

  RxList<DataTableWorking> dataTableDiggingUp = <DataTableWorking>[].obs;
  RxDouble sumDiggingUp = 0.0.obs;

  RxList<DataTableWorking> dataTableDig = <DataTableWorking>[].obs;
  RxDouble sumDig = 0.0.obs;

  RxList<DataTableWorking> dataTableSpreadSandToPipe = <DataTableWorking>[].obs;
  RxDouble sumSpreadSandToPipe = 0.0.obs;

  Rx<DataTableWorking> dataTableVolumeOfPlasticUse = DataTableWorking().obs;
  RxDouble sumVolumeOfPlasticUse = 0.0.obs;

  RxList<DataTableWorking> dataTableFillLandStatus = <DataTableWorking>[].obs;
  RxDouble sumTableFillLandStatus = 0.0.obs;

  RxList<DataTableWorking> dataTableTransporteExcess = <DataTableWorking>[].obs;
  RxDouble sumTransporteExcess = 0.0.obs;

  RxList<XFile> listFilePictreAdd = <XFile>[].obs;
  SetFilePicture(XFile file){
    isLoading.value = true;
    listFilePictreAdd.value.add(file);
    isLoading.value = false;
  }

  DeleteFileReplace(XFile file) async {
    isLoading.value = true;
    listFilePictreAdd.value.remove(file);
    isLoading.value = false;
  }
  getAllContractSuppervisor() {
    isLoading.value = true;
    ContractsService.getContractsSuppervisor().then((value) {

      if (!value.error!) {
        listContract.value = value.data!.contracts!;
        listContractSave =  value.data!.contracts!;
      }else{
        if(value.message =="forbidden"){
          userCtl.pageChange(page: Constant.loginScreen, title: "login");
        }
      }
      isLoading.value = false;
    });
  }
  getContractSelect(ContractData contract, BuildContext context) {
    ContractsService.getContractsFull(contract!.contractUuid!)
        .then((value) {
      if (!value.error!) {

        contractSelect.value = value.data!;
        getWorkpageContract(contract!.contractUuid!);
        getDataPeachBucket();
        getDataMaterial();
        getDataTableCutRoad();
        getDataTableDigging();
        getDataTableReEstablish();
        Navigator.push(context,
            MaterialPageRoute(
              builder: (context) =>
                  SuppervisorScreen(),
            )).then(onGoBack);

      }else{
        if(value.message =="forbidden"){
          userCtl.pageChange(page: Constant.loginScreen, title: "login");
        }
      }
    });
  }
  onGoBack(dynamic value) async {
    dataSupperVisor.value = SupperVisorModel(
      tracking_number: 8,
    );
    listFilePictreAdd.value =[];
    getAllContractSuppervisor();
  }
  getDataTableCutRoad(){
    List<DataTableWorking> listData = [
      DataTableWorking(
        id: 1,
        position:"Lắp đai",
        workName: "Bê tông nhựa",
        totalCount: "0"
      ),
      DataTableWorking(
          id: 2,
          position:"Lắp đai",
          workName: "Bê tông xi măng",
          totalCount: "0"
      ),
      DataTableWorking(
          id: 3,
          position:"Lắp đai",
          workName: "Lề bê tông xi măng",
          totalCount: "0"
      ),
      DataTableWorking(
          id: 4,
          position:"Ống nhánh",
          workName: "Bê tông nhựa",
          totalCount: "0"
      ),
      DataTableWorking(
          id: 5,
          position:"Ống nhánh",
          workName: "Bê tông xi măng",
          totalCount: "0"
      ),
      DataTableWorking(
          id: 6,
          position:"Ống nhánh",
          workName: "Lề bê tông xi măng",
          totalCount: "0"
      ),
    ];
    listTextureInit.value.forEach((item){
      if(item.type =="lap_dat"){
        if(item.textTure =="Bê tông nhựa"){
          double value = double.parse (listData[0].totalCount!)+(item.dai!+item.rong!)*2;
          listData[0].totalCount = value.toString();
        }else if(item.textTure =="Bê tông xi măng"){
          double value = double.parse (listData[0].totalCount!)+(item.dai!+item.rong!)*2;
          listData[1].totalCount = value.toString();
        }else if(item.textTure =="Lề bê tông xi măng"){
          double value = double.parse (listData[0].totalCount!)+(item.dai!+item.rong!)*2;
          listData[2].totalCount = value.toString();
        }
      }else  if(item.type =="ong_nhanh"){
        if(item.textTure =="Bê tông nhựa"){
          double value = double.parse (listData[0].totalCount!)+(item.dai!)*2;
          listData[3].totalCount = value.toString();
        }else if(item.textTure =="Bê tông xi măng"){
          double value = double.parse (listData[0].totalCount!)+(item.dai!)*2;
          listData[4].totalCount = value.toString();
        }else if(item.textTure =="Lề bê tông xi măng"){
          double value = double.parse (listData[0].totalCount!)+(item.dai!)*2;
          listData[5].totalCount = value.toString();
        }
      }
    });
    dataTableCutStreet.value = listData;
    double sum = 0.0;

    dataTableCutStreet.value.forEach((item) {

      sum = sum+  double.parse(item.totalCount!);
    });
    sumCutStreet.value = sum;
  }
  getDataTableDigging(){
    if(contractSelect.value.nghiemthuDaoDuong!=null){
      String dataJson = contractSelect.value.nghiemthuDaoDuong!;
      final listJson = json.decode(dataJson);
      List<DataTableWorking> listData=[];
      for(int i =0 ; i< listJson.length ; i++) {
        Map<String,dynamic> jsonData =listJson[i];
        listData.add(DataTableWorking.fromJson(jsonData));
      }

      List<DataTableWorking> listDataDiggingUp=[];
      List<DataTableWorking> listDataDig=[];
      double _sumDiggingUp = 0.0;
      double _sumDig = 0.0;
      for(int i=0; i< listData.length; i++){
        listData[i].totalCount = listData[i].totalCount! =="NaN" || listData[i].totalCount! =="null"?"0":listData[i].totalCount!;
        if(i< 5){
          listDataDiggingUp.add(listData[i]);
          _sumDiggingUp = _sumDiggingUp+  double.parse(listData[i].totalCount!);
        }else{
          listDataDig.add(listData[i]);
          _sumDig = _sumDig+  double.parse(listData[i].totalCount!);
        }
      }
      dataTableDiggingUp.value = listDataDiggingUp;
      dataTableDig.value = listDataDig;
      sumDiggingUp.value = _sumDiggingUp;
      sumDig.value = _sumDig;
    }
  }
  getDataTableReEstablish(){
    if(contractSelect.value.nghiemthuTaiLap!=null){
      String dataJson = contractSelect.value.nghiemthuTaiLap!;
      final listJson = json.decode(dataJson);
      List<DataTableWorking> listData=[];
      for(int i =0 ; i< listJson.length ; i++) {
        Map<String,dynamic> jsonData =listJson[i];
        listData.add(DataTableWorking.fromJson(jsonData));
      }

      List<DataTableWorking> listDataSpreadSandTopipe=[];

      List<DataTableWorking> listTableFillLandStatus=[];
      double _sumpreadSandTopipe = 0.0;
      double _sumTableFillLandStatus = 0.0;
      for(int i=0; i< listData.length; i++){
        listData[i].totalCount = listData[i].totalCount! =="NaN" || listData[i].totalCount! =="null"?"0":listData[i].totalCount!;
        if(i< 7){
          listDataSpreadSandTopipe.add(listData[i]);
          _sumpreadSandTopipe = _sumpreadSandTopipe+  double.parse(listData[i].totalCount!);
        }else  if(i==7){
          dataTableVolumeOfPlasticUse.value = listData[i];
        }else{
          listTableFillLandStatus.add(listData[i]);
          _sumTableFillLandStatus = _sumTableFillLandStatus+  double.parse(listData[i].totalCount!);
        }
      }
      dataTableSpreadSandToPipe.value = listDataSpreadSandTopipe;
      dataTableFillLandStatus.value = listTableFillLandStatus;
      sumSpreadSandToPipe.value = _sumpreadSandTopipe;
      sumTableFillLandStatus.value = _sumTableFillLandStatus;
    }
  }
  getDataPeachBucket(){
    if(contractSelect.value.streetTextureDiggingValue!=null){
      String dataJsonDigging = contractSelect.value.streetTextureDiggingValue!;
      final listJsonDigging = json.decode(dataJsonDigging);
      String dataJsonTexture = contractSelect.value.streetTextureValue!;
      final listJsonTexture = json.decode(dataJsonTexture);
      List<PeachBucketRow> listData=[];
      for(int i =0 ; i< listJsonDigging.length ; i++) {
        Map<String,dynamic> jsonData =listJsonDigging[i];
        OngCai? ongcai = jsonData['ong_cai'] != null ? OngCai?.fromJson(jsonData['ong_cai']) : null;
        if(ongcai!=null && ongcai?.dai!=null&& ongcai?.rong !=null && ongcai?.sau!=null){
          listData.add(new PeachBucketRow(
              type: "ong_cai",
              dai: ongcai.dai,
              rong: ongcai.rong,
              sau:  ongcai.sau,
              textTure: i > listJsonTexture.length?"":listJsonTexture[i]
          ));
        }
        DauNoi? daunoi = jsonData['dau_noi'] != null ? DauNoi?.fromJson(jsonData['dau_noi']) : null;
        if(daunoi!=null && daunoi?.dai!=null&& daunoi?.rong !=null && daunoi?.sau!=null){
          listData.add(new PeachBucketRow(
              type: "dau_noi",
              dai: daunoi.dai,
              rong: daunoi.rong,
              sau:  daunoi.sau,
              textTure: i > listJsonTexture.length?"":listJsonTexture[i]
          ));
        }
        LapDat? lapdat = jsonData['lap_dat'] != null ? LapDat?.fromJson(jsonData['lap_dat']) : null;
        if(lapdat!=null && lapdat?.dai!=null&& lapdat?.rong !=null && lapdat?.sau!=null){

          listData.add(new PeachBucketRow(
              type: "lap_dat",
              dai: lapdat.dai,
              rong: lapdat.rong,
              sau:  lapdat.sau,
              textTure: i > listJsonTexture.length?"":listJsonTexture[i]
          ));
        }
        OngNhanh? ongnhanh = jsonData['ong_nhanh'] != null
            ? OngNhanh?.fromJson(jsonData['ong_nhanh'])
            : null;
        if(ongnhanh!=null && ongnhanh?.dai!=null&& ongnhanh?.rong !=null && ongnhanh?.sau!=null){
          listData.add(new PeachBucketRow(
              type: "ong_nhanh",
              dai: ongnhanh.dai,
              rong: ongnhanh.rong,
              sau:  ongnhanh.sau,
              textTure: i > listJsonTexture.length?"":listJsonTexture[i]
          ));
        }
        NhaDan? nhadan = jsonData['nha_dan'] != null ? NhaDan?.fromJson(jsonData['nha_dan']) : null;
        if(nhadan!=null && nhadan?.dai!=null&& nhadan?.rong !=null && nhadan?.sau!=null){
          listData.add(new PeachBucketRow(
              type: "nha_dan",
              dai: nhadan.dai,
              rong: nhadan.rong,
              sau:  nhadan.sau,
              textTure: i > listJsonTexture.length?"":listJsonTexture[i]
          ));
        }
      }
      listTextureInit.value = listData;

    }
  }
  getDataMaterial(){
    if(contractSelect.value.materialInformation!=null) {
      String dataJsonMaterial = contractSelect.value.materialInformation!;
      var listJsonMaterial = json.decode(dataJsonMaterial);

      List<MaterialData> listdata = <MaterialData>[];

      for (int i = 0; i < listJsonMaterial.length; i++) {
        for (int j = 0; j < materialCtl.materials.value.length; j++) {
          Map<String,dynamic> jsonData = listJsonMaterial[i];
          MaterialSurveyModel materialSurvey = MaterialSurveyModel.fromJson(jsonData);
          if (materialSurvey.activeId ==
              materialCtl.materials.value[j].productId) {
            materialCtl.materials.value[j].productQuantity =
                materialSurvey.productQuantity;
            listdata.add(materialCtl.materials.value[j]);
            break;
          }
        }
      }
      listMaterialSurey.value = listdata;

    }
  }
  getWorkpageContract(String id){
    WorkpageService.getContractWorkpage(id)
        .then((value) {
      if (!value.error!) {
        dataWorkPage.value = value.data!;
      }
    });
  }
  setNote(String value){
    dataSupperVisor.value.page_supervision_note = value;
  }

  acceptSupperVisor(BuildContext context, bool reCheck){
    isLoading.value = true;
    dataSupperVisor.value.contract_uuid = contractSelect.value.contractUuid;
    dataSupperVisor.value.confirm_person = loginCtl.dataLogin.value.fullName;
    dataSupperVisor.value.confirm_person_department =
        loginCtl.dataLogin.value.departmentName;
    dataSupperVisor.value.constructionSupervisorConfirm = true;
    if(reCheck){
      dataSupperVisor.value.constructionRecheck = true;
    }
      List<File> listFile = [];
      listFilePictreAdd.value.forEach((item) {
        listFile.add(File(item.path));
      });
      dataSupperVisor.value.listFile = listFile;



    SupperVisorService.acceptSupperVisor(dataSupperVisor.value, dataSupperVisor.value.contract_uuid!).then((value) {

        if(!value.error!){

          Navigator.pop(context);
        }else{
          showAlertDialog(context,"Lõi! \r\nKhông gửi được dữ liệu");
        }


    });
    isLoading.value = false;
  }

  RxString typeSearch = Constant.listSearch.first.obs;

  chooseTypeSearch(String type) {
    typeSearch.value = type;
  }

  String? customerAddress="";
  String? customerStreet="";
  searchContrach(String value) {
    if (value == "") {
      listContract.value = listContractSave;
    }else {
      if (typeSearch.value == "Số hợp đồng") {
        var listContractSearch = listContractSave
            .where((item) => item.contractCode!.contains(value.toUpperCase()))
            .toList();
        listContract.value = listContractSearch;
      } else if (typeSearch.value == "Họ và tên") {
        var listContractSearch = listContractSave
            .where((item) => item.customerName!.contains(value.toUpperCase()))
            .toList();
        listContract.value = listContractSearch;
      } else if (typeSearch.value == "Số điện thoại") {
        var listContractSearch = listContractSave
            .where((item) => item.customerPhone!.contains(value.toUpperCase()))
            .toList();
        listContract.value = listContractSearch;
      }
    }
  }
  searchContrachAddress(String value, String type) {
    if (value == "") {
      listContract.value = listContractSave;
    }else {
      if (type== "Address") {
        customerAddress = value;
      } else if (type == "Street") {
        customerStreet = value;
      }
      var listContractSearch1 = listContractSave;
      if(customerAddress!="") {
        listContractSearch1 = listContractSave.where((item) =>
            item.customerAddress!.contains(customerAddress!.toUpperCase()))
            .toList();
      }
      var listContractSearch = listContractSearch1;
      if(customerStreet !="") {
        listContractSearch = listContractSearch1
            .where((item) =>
            item.customerStreet!.contains(customerStreet!.toUpperCase()))
            .toList();
      }
      listContract.value = listContractSearch;
    }
  }


}