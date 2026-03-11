import 'dart:convert';
import 'dart:io';

import 'package:dichvucapnuoc/constants/constant.dart';
import 'package:dichvucapnuoc/controls/login_controller.dart';
import 'package:dichvucapnuoc/controls/material_controller.dart';
import 'package:dichvucapnuoc/controls/user_controller.dart';
import 'package:dichvucapnuoc/models/ListModel.dart';
import 'package:dichvucapnuoc/models/contract_model.dart';
import 'package:dichvucapnuoc/models/datatableworking_model.dart';
import 'package:dichvucapnuoc/models/fullcontract_model.dart';
import 'package:dichvucapnuoc/models/material_model.dart';
import 'package:dichvucapnuoc/models/materialsurvey_model.dart';
import 'package:dichvucapnuoc/models/materialworking_model.dart';
import 'package:dichvucapnuoc/models/peachbucket_model.dart';
import 'package:dichvucapnuoc/models/working_model.dart';
import 'package:dichvucapnuoc/models/workpage_model.dart';
import 'package:dichvucapnuoc/screen/login/login_screen.dart';
import 'package:dichvucapnuoc/screen/working/working_screen.dart';
import 'package:dichvucapnuoc/services/contracts_service.dart';
import 'package:dichvucapnuoc/services/working_service.dart';
import 'package:dichvucapnuoc/services/workpage_service.dart';
import 'package:dichvucapnuoc/shares/component/row_spinermodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dichvucapnuoc/services/api_service.dart';

class WorkingController extends GetxController {
  MaterialContrller materialCtl = Get.find();
  LoginController loginCtl = Get.find();
  UserController userCtl = Get.find();
  RxList<ContractData> listContract = <ContractData>[].obs;
  List<ContractData> listContractSave = <ContractData>[];
  Rx<FullContractData> contractSelect = FullContractData().obs;
  RxList<PeachBucketRow> listTextureInit = <PeachBucketRow>[].obs;
  RxList<MaterialData> listMaterialSurey = <MaterialData>[].obs;
  Rx<MaterialData> materialData = MaterialData().obs;
  Rx<WorkingModel> dataWorking = WorkingModel().obs;

  RxBool contract_is_trouble = false.obs;
  RxBool contract_trouble_reason_other = false.obs;
  String contract_trouble_reason = "";

  RxList<PhotoItem> listFileBeforeConstruction = <PhotoItem>[].obs;
  RxList<PhotoItem> listFileDuringConstruction = <PhotoItem>[].obs;
  RxList<PhotoItem> listFileAfterConstruction = <PhotoItem>[].obs;
  RxList<String> deletedFilesList = <String>[].obs;

  RxBool isLoading = false.obs;

  Rx<DataWorkPage> dataWorkPage = DataWorkPage().obs;

  RxList<DataTableWorking> listDigToRoad = <DataTableWorking>[].obs;
  RxList<DataTableWorking> listReEstablish = <DataTableWorking>[].obs;

  @override
  void onInit() {
    super.onInit();
  }

  getAllContractWorking() {
    isLoading.value = true;
    ContractsService.getContractsWorking().then((value) {
      if (!value.error!) {
        listContract.value = value.data!.contracts!;
        listContractSave = value.data!.contracts!;
      }else{
        if(value.message =="forbidden"){
          userCtl.pageChange(page: Constant.loginScreen, title: "login");
        }
      }
      isLoading.value = false;
    });
  }

  getContractSelect(ContractData contract, BuildContext context) {
    ContractsService.getContractsFull(contract!.contractUuid!).then((value) {
      if (!value.error!) {
        contractSelect.value = value.data!;
        getWorkpageContract(contract!.contractUuid!);
        getDataPeachBucket();
        getExistingPhotos();
        getDataMaterial(value.data!.materialInformation!=null?value.data!.materialInformation!:"");
        getDataTableCutRoad();
        getDataTableCatMatDuong();
        getDataTableDigging();
        getDataTableReEstablish();
        dataWorking.value.locationClock = value.data!.locationClock??"";
        contract_is_trouble.value = false;
        contract_trouble_reason_other.value = false;
        contract_trouble_reason = "";
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => WorkingScreen(),
            )).then(onGoBack);
      }else{
        if(value.message =="forbidden"){
          userCtl.pageChange(page: Constant.loginScreen, title: "login");
        }
      }
    });
  }

  getExistingPhotos() {
    listFileBeforeConstruction.value = [];
    listFileDuringConstruction.value = [];
    listFileAfterConstruction.value = [];

    contractSelect.value.executiveFiles?.forEach((item) {
      if (item.executiveDocumentUrl == null) return;
      String url = ApiService.baseUrlImage + item.executiveDocumentUrl!;
      PhotoItem photo = PhotoItem(oldUrl: url, oldUuid: item.executiveDocumentUuid);
      if (item.constructionPhase == "before") {
        listFileBeforeConstruction.add(photo);
      } else if (item.constructionPhase == "after") {
        listFileAfterConstruction.add(photo);
      } else {
        listFileDuringConstruction.add(photo);
      }
    });
  }

  getWorkpageContract(String id) {
    WorkpageService.getContractWorkpage(id).then((value) {
      if (!value.error! && value.data != null) {
        dataWorkPage.value = value.data!;
      }else{
        if(value.message =="forbidden"){
          userCtl.pageChange(page: Constant.loginScreen, title: "login");
        }
      }
    });
  }

  setFileBeforeConstruction(XFile file) =>
      listFileBeforeConstruction.add(PhotoItem(newFile: file));
  setFileDuringConstruction(XFile file) =>
      listFileDuringConstruction.add(PhotoItem(newFile: file));
  setFileAfterConstruction(XFile file) =>
      listFileAfterConstruction.add(PhotoItem(newFile: file));

  deleteFileBeforeConstruction(PhotoItem item) {
    if (!item.isNew && item.oldUuid != null) {
      deletedFilesList.add(item.oldUuid!);
    }
    listFileBeforeConstruction.remove(item);
  }
  deleteFileDuringConstruction(PhotoItem item) {
    if (!item.isNew && item.oldUuid != null) {
      deletedFilesList.add(item.oldUuid!);
    }
    listFileDuringConstruction.remove(item);
  }
  deleteFileAfterConstruction(PhotoItem item) {
    if (!item.isNew && item.oldUuid != null) {
      deletedFilesList.add(item.oldUuid!);
    }
    listFileAfterConstruction.remove(item);
  }

  onGoBack(dynamic value) async {
    listTextureInit.value =[];
    listMaterialSurey.value =[];
    contractSelect.value = FullContractData();
    listFileBeforeConstruction.value = [];
    listFileDuringConstruction.value = [];
    listFileAfterConstruction.value = [];
    deletedFilesList.value = [];

    dataWorking.value = WorkingModel();
    dataWorkPage.value = DataWorkPage();
    getAllContractWorking();
  }

  acceptReportWorking(BuildContext context) {
    isLoading.value = true;
    if( dataWorking.value.locationClock ==""){
      showAlertDialog(context, "Lõi! \r\nVui lòng chọn vị trí đồng hồ");
    }else {
      if (contract_is_trouble.value == true) {
        acceptWorking(context);
      } else {
        if (listFileBeforeConstruction.isEmpty) {
          showAlertDialog(context, "Vui lòng chụp ảnh trước thi công");
          isLoading.value = false;
          return;
        }
        if (listFileDuringConstruction.isEmpty) {
          showAlertDialog(context, "Vui lòng chụp ảnh trong thi công");
          isLoading.value = false;
          return;
        }
        if (listFileAfterConstruction.isEmpty) {
          showAlertDialog(context, "Vui lòng chụp ảnh sau thi công");
          isLoading.value = false;
          return;
        }
        WorkpageService.acceptContractWorkpage(
            dataWorkPage.value, contractSelect.value.contractUuid!)
            .then((value) {
          if (!value.error!) {
            List<MaterialWorkingModel> listMaterialWorking = [];
            for (int i = 0; i < listMaterialSurey.value.length; i++) {
              listMaterialWorking.add(MaterialWorkingModel(
                colId: i + 1,
                colProductCode: listMaterialSurey.value[i].productCode,
                colProductName: listMaterialSurey.value[i].productName,
                colProductQuantity: listMaterialSurey.value[i].productQuantity,
                colProductUnit: listMaterialSurey.value[i].productUnit,
              ));
            }
            WorkingService.acceptWorkingReport(
                listDigToRoad.value,
                listReEstablish.value,
                listMaterialWorking,
                dataTableCatMatDuong.value,
                contractSelect.value.contractUuid!)
                .then((value) {
              if (!value.error!) {
                acceptWorking(context);
              }
            });
          }
        });
      }
    }
    isLoading.value = false;
  }

  acceptWorking(BuildContext context) {
    List<PhaseFile> listFile = [
      ...listFileBeforeConstruction.where((p) => p.isNew).map((p) => PhaseFile(file: File(p.newFile!.path), phase: "before")),
      ...listFileDuringConstruction.where((p) => p.isNew).map((p) => PhaseFile(file: File(p.newFile!.path), phase: "during")),
      ...listFileAfterConstruction.where((p) => p.isNew).map((p) => PhaseFile(file: File(p.newFile!.path), phase: "after")),
    ];
    if(contract_is_trouble.value ==true){
      dataWorking.value.contractTroubleReason = contract_trouble_reason;
    }
    dataWorking.value.contractIsTrouble = contract_is_trouble.value;
    dataWorking.value.confirmPerson = loginCtl.dataLogin.value.fullName;
    dataWorking.value.confirmPersonDepartment =  loginCtl.dataLogin.value.departmentName;
    dataWorking.value.contractUuid = contractSelect.value.contractUuid;
    dataWorking.value.trackingNumber = 9;
    dataWorking.value.updateConstructionInfo = true;
    WorkingService.acceptWorking(
        dataWorking.value, listFile, contractSelect.value.contractUuid!,  deletedFiles: deletedFilesList.value)
        .then((value) {
      if (!value.error!) {
        // showAlertDialog(context, "Lưu dữ liệu bảng nghiệm thu thành công");
        Navigator.pop(context);
      }
    });
  }


  getDataPeachBucket() {
    if (contractSelect.value?.streetTextureDiggingValue != null) {
      String dataJsonDigging = contractSelect.value.streetTextureDiggingValue!;
      final listJsonDigging = json.decode(dataJsonDigging);
      String dataJsonTexture = contractSelect.value.streetTextureValue!;
      final listJsonTexture = json.decode(dataJsonTexture);
      List<PeachBucketRow> listData = [];
      for (int i = 0; i < listJsonDigging.length; i++) {
        Map<String, dynamic> jsonData = listJsonDigging[i];
        OngCai? ongcai = jsonData['ong_cai'] != null
            ? OngCai?.fromJson(jsonData['ong_cai'])
            : null;
        if (ongcai != null) {
          listData.add(new PeachBucketRow(
              type: "ong_cai",
              dai: ongcai.dai,
              rong: ongcai.rong,
              sau: ongcai.sau,
              textTure: i > listJsonTexture.length
                  ? ""
                  : listJsonTexture[i] is String
                  ? listJsonTexture[i]
                  : ""));
        }
        DauNoi? daunoi = jsonData['dau_noi'] != null
            ? DauNoi?.fromJson(jsonData['dau_noi'])
            : null;
        if (daunoi != null) {
          listData.add(new PeachBucketRow(
              type: "dau_noi",
              dai: daunoi.dai,
              rong: daunoi.rong,
              sau: daunoi.sau,
              textTure: i > listJsonTexture.length
                  ? ""
                  : listJsonTexture[i] is String
                  ? listJsonTexture[i]
                  : ""));
        }
        LapDat? lapdat = jsonData['lap_dat'] != null
            ? LapDat?.fromJson(jsonData['lap_dat'])
            : null;
        if (lapdat != null) {
          print(listJsonTexture[i]);
          print(listJsonTexture[i] is String);
          listData.add(new PeachBucketRow(
              type: "lap_dat",
              dai: lapdat.dai,
              rong: lapdat.rong,
              sau: lapdat.sau,
              textTure: i > listJsonTexture.length
                  ? ""
                  : listJsonTexture[i] is String
                  ? listJsonTexture[i]
                  : ""));
        }
        OngNhanh? ongnhanh = jsonData['ong_nhanh'] != null
            ? OngNhanh?.fromJson(jsonData['ong_nhanh'])
            : null;
        if (ongnhanh != null) {
          listData.add(new PeachBucketRow(
              type: "ong_nhanh",
              dai: ongnhanh.dai,
              rong: ongnhanh.rong,
              sau: ongnhanh.sau,
              textTure: i > listJsonTexture.length
                  ? ""
                  : listJsonTexture[i] is String
                  ? listJsonTexture[i]
                  : ""));
        }
        NhaDan? nhadan = jsonData['nha_dan'] != null
            ? NhaDan?.fromJson(jsonData['nha_dan'])
            : null;
        if (nhadan != null) {
          listData.add(new PeachBucketRow(
              type: "nha_dan",
              dai: nhadan.dai,
              rong: nhadan.rong,
              sau: nhadan.sau,
              textTure: i > listJsonTexture.length
                  ? ""
                  : listJsonTexture[i] is String
                  ? listJsonTexture[i]
                  : ""));
        }
      }
      listTextureInit.value = listData;
    }else{
      if(contractSelect.value.defaultPipeValue =="true"){
        listTextureInit.value =  [
          PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "lap_dat"),
          PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "ong_nhanh"),
          PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "nha_dan"),];
      }else{
        listTextureInit.value =  [
          PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "ong_cai"),
          PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "dau_noi"),
          PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "lap_dat"),
          PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "ong_nhanh"),
          PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "nha_dan"),];
      }
    }
  }


  onChangeAddPeachBucket( PeachBucketRow typeAdd) {
    // PeachBucketRow typeAdd = listTextureInit.value[pos];
    int pos =0;
    typeAdd.type = convertTitleTypePeachBucket(typeAdd.type!);
    for( int i=0; i< listTextureInit.value.length; i++){
      if(listTextureInit.value[i].type== typeAdd.type){
        pos = i;
      }
    }

    listTextureInit.value.insert(
        pos + 1,
        typeAdd);
    listTextureInit.refresh();
  }
  String convertTitleTypePeachBucket(String value) {
    if (value == "Ống cái") {
      return "ong_cai";
    } else if (value == "Đấu nối") {
      return "dau_noi";
    } else if (value == "Lắp đai") {
      return "lap_dat";
    } else if (value == "Ống nhánh") {
      return "ong_nhanh";
    } else if (value == "Nhà dân") {
      return "nha_dan";
    } else {
      return "";
    }
  }

  onChangeDeletePeachBucket(pos) {
    listTextureInit.value.removeAt(pos);
    listTextureInit.refresh();
  }

  onChangeEditPeachBucket(PeachBucketRow value, int pos) {
    listTextureInit.value[pos] = value;
    listTextureInit.refresh();
  }

  getDataMaterial(String dataJsonMaterial) {
    if (dataJsonMaterial != "") {

      var listJsonMaterial = json.decode(dataJsonMaterial);

      List<MaterialData> listdata = <MaterialData>[];

      for (int i = 0; i < listJsonMaterial.length; i++) {
        for (int j = 0; j < materialCtl.materials.value.length; j++) {
          Map<String, dynamic> jsonData = listJsonMaterial[i];
          MaterialSurveyModel materialSurvey =
          MaterialSurveyModel.fromJson(jsonData);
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

  onChangeAddMaterial() {
    listMaterialSurey.value.add( materialData.value);
    listMaterialSurey.refresh();

  }
  onChangeEditMaterial(int pos) {
    listMaterialSurey.value[pos] = materialData.value;
    listMaterialSurey.refresh();
  }

  onChangeDeleteMaterial(int pos) {
    listMaterialSurey.value.removeAt(pos);
    listMaterialSurey.refresh();
  }

  setTrouble(String value) {
    if (value == "Trở ngại") {
      contract_is_trouble.value = true;
    } else {
      contract_is_trouble.value = false;
    }
  }

  setTroubleReason(String value) {
    if (value == "Lý do khác") {
      contract_trouble_reason_other.value = true;
    } else {
      contract_trouble_reason_other.value = false;
      contract_trouble_reason = value;
    }
  }

  setTroubleReasonOther(String value) {
    contract_trouble_reason = value;
  }

  setDataInstallInfomation(ListModel item) {
    if (item.label == "dhnCode") {
      dataWorkPage.value.dhnCode = item.value;
    } else if (item.label == "dhnSize") {
      dataWorkPage.value.dhnSize = item.value;
    } else if (item.label == "dhnIndexNew") {
      dataWorkPage.value.dhnIndexNew = item.value;
    } else if (item.label == "dhnIndexOld") {
      dataWorkPage.value.dhnIndexOld = item.value;
    } else if (item.label == "dhnStatusLead") {
      dataWorkPage.value.dhnStatusLead = item.value;
    } else if (item.label == "dhnSetLead") {
      dataWorkPage.value.dhnSetLead = item.value;
    } else if (item.label == "flowmeterCode") {
      dataWorkPage.value.flowmeterCode = item.value;
    } else if (item.label == "verifyUnit") {
      dataWorkPage.value.verifyUnit = item.value;
    } else if (item.label == "verifyDate") {
      dataWorkPage.value.verifyDate = item.value;
    }
  }

  RxList<DataTableWorking> dataTableCutStreet = <DataTableWorking>[].obs;
  RxList<DataTableWorking> dataTableCatMatDuong = <DataTableWorking>[].obs;
  RxDouble sumCutStreet = 0.0.obs;

  getDataTableCutRoad() {
    List<DataTableWorking> listData = [
      DataTableWorking(
          id: 1,
          position: "Lắp đai",
          workName: "Bê tông nhựa",
          totalCount: "0"),
      DataTableWorking(
          id: 2,
          position: "Lắp đai",
          workName: "Bê tông xi măng",
          totalCount: "0"),
      DataTableWorking(
          id: 3,
          position: "Lắp đai",
          workName: "Lề bê tông xi măng",
          totalCount: "0"),
      DataTableWorking(
          id: 4,
          position: "Ống nhánh",
          workName: "Bê tông nhựa",
          totalCount: "0"),
      DataTableWorking(
          id: 5,
          position: "Ống nhánh",
          workName: "Bê tông xi măng",
          totalCount: "0"),
      DataTableWorking(
          id: 6,
          position: "Ống nhánh",
          workName: "Lề bê tông xi măng",
          totalCount: "0"),
    ];
    listTextureInit.value.forEach((item) {
      if (item.type == "lap_dat") {
        if (item.textTure == "Bê tông nhựa") {
          double value = double.parse(listData[0].totalCount!) +
              (item.dai! + item.rong!) * 2;
          listData[0].totalCount = value.toString();
        } else if (item.textTure == "Bê tông xi măng") {
          double value = double.parse(listData[0].totalCount!) +
              (item.dai! + item.rong!) * 2;
          listData[1].totalCount = value.toString();
        } else if (item.textTure == "Lề bê tông xi măng") {
          double value = double.parse(listData[0].totalCount!) +
              (item.dai! + item.rong!) * 2;
          listData[2].totalCount = value.toString();
        }
      } else if (item.type == "ong_nhanh") {
        if (item.textTure == "Bê tông nhựa") {
          double value =
              double.parse(listData[0].totalCount!) + (item.dai!) * 2;
          listData[3].totalCount = value.toString();
        } else if (item.textTure == "Bê tông xi măng") {
          double value =
              double.parse(listData[0].totalCount!) + (item.dai!) * 2;
          listData[4].totalCount = value.toString();
        } else if (item.textTure == "Lề bê tông xi măng") {
          double value =
              double.parse(listData[0].totalCount!) + (item.dai!) * 2;
          listData[5].totalCount = value.toString();
        }
      }
    });
    dataTableCutStreet.value = listData;
    double sum = 0.0;

    dataTableCutStreet.value.forEach((item) {
      sum = sum + double.parse(item.totalCount!);
    });
    sumCutStreet.value = sum;
  }
  getDataTableCatMatDuong() {
    if (contractSelect.value.nghiemthuCatMatDuong != null) {
      final listJson = json.decode(contractSelect.value.nghiemthuCatMatDuong!);
      dataTableCatMatDuong.value = listJson
          .map<DataTableWorking>((e) => DataTableWorking.fromJson(e))
          .toList();
      return;
    }

    List<DataTableWorking> listData = [
      DataTableWorking(id: 0, position: "Lắp đai", workName: "Bê tông nhựa", unit: "m", totalCount: "0"),
      DataTableWorking(id: 1, position: "Lắp đai", workName: "Bê tông xi măng", unit: "m", totalCount: "0"),
      DataTableWorking(id: 2, position: "Lắp đai", workName: "Lề bê tông xi măng", unit: "m", totalCount: "0"),
      DataTableWorking(id: 3, position: "Ống nhánh", workName: "Bê tông nhựa", unit: "m", totalCount: "0"),
      DataTableWorking(id: 4, position: "Ống nhánh", workName: "Bê tông xi măng", unit: "m", totalCount: "0"),
      DataTableWorking(id: 5, position: "Ống nhánh", workName: "Lề bê tông xi măng", unit: "m", totalCount: "0"),
    ];

    listTextureInit.value.forEach((item) {
      if (item.type == "lap_dat") {
        double value = (item.dai! + item.rong!) * 2;
        if (item.textTure == "Bê tông nhựa") {
          listData[0].totalCount = (double.parse(listData[0].totalCount!) + value).toStringAsFixed(3);
        } else if (item.textTure == "Bê tông xi măng") {
          listData[1].totalCount = (double.parse(listData[1].totalCount!) + value).toStringAsFixed(3);
        } else if (item.textTure == "Lề bê tông xi măng") {
          listData[2].totalCount = (double.parse(listData[2].totalCount!) + value).toStringAsFixed(3);
        }
      } else if (item.type == "ong_nhanh") {
        double value = item.dai! * 2;
        if (item.textTure == "Bê tông nhựa") {
          listData[3].totalCount = (double.parse(listData[3].totalCount!) + value).toStringAsFixed(3);
        } else if (item.textTure == "Bê tông xi măng") {
          listData[4].totalCount = (double.parse(listData[4].totalCount!) + value).toStringAsFixed(3);
        } else if (item.textTure == "Lề bê tông xi măng") {
          listData[5].totalCount = (double.parse(listData[5].totalCount!) + value).toStringAsFixed(3);
        }
      }
    });

    dataTableCatMatDuong.value = listData;
  }

  RxList<DataTableWorking> dataTableDiggingUp = <DataTableWorking>[].obs;
  RxDouble sumDiggingUp = 0.0.obs;
  RxList<DataTableWorking> dataTableDig = <DataTableWorking>[].obs;
  RxDouble sumDig = 0.0.obs;

  getDataTableDigging() {
    if (contractSelect?.value.nghiemthuDaoDuong != null) {
      String dataJson = contractSelect.value.nghiemthuDaoDuong!;
      final listJson = json.decode(dataJson);
      List<DataTableWorking> listData = [];
      for (int i = 0; i < listJson.length; i++) {
        Map<String, dynamic> jsonData = listJson[i];
        listData.add(DataTableWorking.fromJson(jsonData));
      }
      listDigToRoad.value = listData;
      List<DataTableWorking> listDataDiggingUp = [];
      List<DataTableWorking> listDataDig = [];
      double _sumDiggingUp = 0.0;
      double _sumDig = 0.0;
      for (int i = 0; i < listDigToRoad.value.length; i++) {
        listDigToRoad.value[i].totalCount =
        listDigToRoad.value[i].totalCount! == "NaN" ||
            listDigToRoad.value[i].totalCount! == "null"
            ? "0"
            : listDigToRoad.value[i].totalCount!;
        if (i < 5) {
          listDataDiggingUp.add(listDigToRoad.value[i]);
          _sumDiggingUp =
              _sumDiggingUp + double.parse(listDigToRoad.value[i].totalCount!);
        } else {
          listDataDig.add(listDigToRoad.value[i]);
          _sumDig = _sumDig + double.parse(listDigToRoad.value[i].totalCount!);
        }
      }
      dataTableDiggingUp.value = listDataDiggingUp;
      dataTableDig.value = listDataDig;
      sumDiggingUp.value = _sumDiggingUp;
      sumDig.value = _sumDig;
    } else {
      listDigToRoad.value = [
        DataTableWorking(
            id: 0,
            position: "Lắp đai",
            workName: "Vị trí lắp đai",
            point: "lap_dat",
            type: "Đào bốc mặt đường",
            unit: "m3",
            order: 1,
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 1,
            position: "Lắp đai",
            workName: "Vị trí lắp đai",
            point: "lap_dat",
            type: "Đào bốc mặt đường",
            unit: "m3",
            order: 2,
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 2,
            position: "Ống ngánh",
            workName: "Vị trí đường ống",
            point: "ong_nhanh",
            type: "Đào bốc mặt đường",
            unit: "m3",
            order: 1,
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 3,
            position: "Ống ngánh",
            workName: "Vị trí đường ống",
            point: "ong_nhanh",
            type: "Đào bốc mặt đường",
            unit: "m3",
            order: 2,
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 4,
            position: "Ống ngánh",
            workName: "Vị trí đường ống",
            point: "ong_nhanh",
            type: "Đào bốc mặt đường",
            unit: "m3",
            order: 3,
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 5,
            position: "Lắp đai",
            workName: "Vị trí lắp đai",
            point: "lap_dat",
            type: "Đào đường phui",
            unit: "m3",
            order: 1,
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 6,
            position: "Lắp đai",
            workName: "Vị trí lắp đai",
            point: "lap_dat",
            type: "Đào đường phui",
            unit: "m3",
            order: 2,
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 7,
            position: "Ống ngánh",
            workName: "Vị trí đường ống",
            point: "ong_nhanh",
            type: "Đào đường phui",
            unit: "m3",
            order: 1,
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 8,
            position: "Ống ngánh",
            workName: "Vị trí đường ống",
            point: "ong_nhanh",
            type: "Đào đường phui",
            unit: "m3",
            order: 2,
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 9,
            position: "Ống ngánh",
            workName: "Vị trí đường ống",
            point: "ong_nhanh",
            type: "Đào đường phui",
            unit: "m3",
            order: 3,
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 10,
            position: "Nhà dân",
            workName: "Vị trí nhà dân",
            point: "nha_dan",
            type: "Đào đường phui",
            unit: "m3",
            order: 1,
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 11,
            position: "Nhà dân",
            workName: "Vị trí nhà dân",
            point: "nha_dan",
            type: "Đào đường phui",
            unit: "m3",
            order: 2,
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
      ];

      int indexDiggingUpLapDai = 0;
      int indexDiggingUpOngNhanh = 2;

      int indexDiggingLapDai = 5;
      int indexDiggingOngNhanh = 7;
      int indexDiggingNhaDan = 10;
      listTextureInit.value.forEach((item) {
        if (item.type == "lap_dat") {
          if (item.textTure == "Bê tông nhựa" ||
              item.textTure == "Bê tông xi măng" ||
              item.textTure == "Lề bê tông xi măng") {
            double value = (item.dai! * item.rong! * 0.1);
            listDigToRoad.value[indexDiggingUpLapDai].workName = item.textTure;
            listDigToRoad.value[indexDiggingUpLapDai].l = item.dai;
            listDigToRoad.value[indexDiggingUpLapDai].b = item.rong;
            listDigToRoad.value[indexDiggingUpLapDai].h = 0.1;
            listDigToRoad.value[indexDiggingUpLapDai].totalCount =
                value.toStringAsFixed(3);
            indexDiggingUpLapDai++;
          }
          if (item.textTure != "") {
            double value = (item.dai! * item.rong! * (item.sau! - 0.1));
            listDigToRoad.value[indexDiggingLapDai].workName = item.textTure;
            listDigToRoad.value[indexDiggingLapDai].l = item.dai;
            listDigToRoad.value[indexDiggingLapDai].b = item.rong;
            listDigToRoad.value[indexDiggingLapDai].h = item.sau! - 0.1;
            listDigToRoad.value[indexDiggingLapDai].totalCount =
                value.toStringAsFixed(3);
            indexDiggingLapDai++;
          }
        } else if (item.type == "ong_nhanh") {
          if (item.textTure == "Bê tông nhựa" ||
              item.textTure == "Bê tông xi măng" ||
              item.textTure == "Lề bê tông xi măng") {
            double value = (item.dai! * item.rong! * 0.1);
            listDigToRoad.value[indexDiggingUpOngNhanh].workName =
                item.textTure;
            listDigToRoad.value[indexDiggingUpOngNhanh].l = item.dai;
            listDigToRoad.value[indexDiggingUpOngNhanh].b = item.rong;
            listDigToRoad.value[indexDiggingUpOngNhanh].h = 0.1;
            listDigToRoad.value[indexDiggingUpOngNhanh].totalCount =
                value.toStringAsFixed(3);
            indexDiggingUpOngNhanh++;
          }
          if (item.textTure != "") {
            double value = (item.dai! * item.rong! * (item.sau! - 0.1));
            listDigToRoad.value[indexDiggingOngNhanh].workName = item.textTure;
            listDigToRoad.value[indexDiggingOngNhanh].l = item.dai;
            listDigToRoad.value[indexDiggingOngNhanh].b = item.rong;
            listDigToRoad.value[indexDiggingOngNhanh].h = item.sau! - 0.1;
            listDigToRoad.value[indexDiggingOngNhanh].totalCount =
                value.toStringAsFixed(3);
            indexDiggingOngNhanh++;
          }
        } else if (item.type == "nha_dan") {
          if (item.textTure != "") {
            double value = (item.dai! * item.rong! * (item.sau! - 0.1));
            listDigToRoad.value[indexDiggingNhaDan].workName = item.textTure;
            listDigToRoad.value[indexDiggingNhaDan].l = item.dai;
            listDigToRoad.value[indexDiggingNhaDan].b = item.rong;
            listDigToRoad.value[indexDiggingNhaDan].h = item.sau! - 0.1;
            listDigToRoad.value[indexDiggingNhaDan].totalCount =
                value.toStringAsFixed(3);
            indexDiggingNhaDan++;
          }
        }
      });
      List<DataTableWorking> listDataDiggingUp = [];
      List<DataTableWorking> listDataDig = [];
      double _sumDiggingUp = 0.0;
      double _sumDig = 0.0;
      for (int i = 0; i < listDigToRoad.value.length; i++) {
        listDigToRoad.value[i].totalCount =
        listDigToRoad.value[i].totalCount! == "NaN" ||
            listDigToRoad.value[i].totalCount! == "null"
            ? "0"
            : listDigToRoad.value[i].totalCount!;
        if (i < 5) {
          listDataDiggingUp.add(listDigToRoad.value[i]);
          _sumDiggingUp =
              _sumDiggingUp + double.parse(listDigToRoad.value[i].totalCount!);
        } else {
          listDataDig.add(listDigToRoad.value[i]);
          _sumDig = _sumDig + double.parse(listDigToRoad.value[i].totalCount!);
        }
      }
      dataTableDiggingUp.value = listDataDiggingUp;
      dataTableDig.value = listDataDig;
      sumDiggingUp.value = _sumDiggingUp;
      sumDig.value = _sumDig;
    }
  }

  RxList<DataTableWorking> dataTableSpreadSandToPipe = <DataTableWorking>[].obs;
  RxDouble sumSpreadSandToPipe = 0.0.obs;

  Rx<DataTableWorking> dataTableVolumeOfPlasticUse = DataTableWorking().obs;
  RxDouble sumVolumeOfPlasticUse = 0.0.obs;

  RxList<DataTableWorking> dataTableFillLandStatus = <DataTableWorking>[].obs;
  RxDouble sumTableFillLandStatus = 0.0.obs;

  RxList<DataTableWorking> dataTableTransporteExcess = <DataTableWorking>[].obs;
  RxDouble sumTransporteExcess = 0.0.obs;

  getDataTableReEstablish() {
    if (contractSelect?.value?.nghiemthuTaiLap != null) {
      String dataJson = contractSelect.value.nghiemthuTaiLap!;
      final listJson = json.decode(dataJson);
      List<DataTableWorking> listData = [];
      for (int i = 0; i < listJson.length; i++) {
        Map<String, dynamic> jsonData = listJson[i];
        listData.add(DataTableWorking.fromJson(jsonData));
      }
      listReEstablish.value = listData;
      List<DataTableWorking> listDataSpreadSandTopipe = [];

      List<DataTableWorking> listTableFillLandStatus = [];
      double _sumpreadSandTopipe = 0.0;
      double _sumTableFillLandStatus = 0.0;
      for (int i = 0; i < listReEstablish.value.length; i++) {
        listReEstablish.value[i].totalCount =
        listReEstablish.value[i].totalCount! == "NaN" ||
            listReEstablish.value[i].totalCount! == "null"
            ? "0"
            : listReEstablish.value[i].totalCount!;
        if (i < 7) {
          listDataSpreadSandTopipe.add(listReEstablish.value[i]);
          _sumpreadSandTopipe = _sumpreadSandTopipe +
              double.parse(listReEstablish.value[i].totalCount!);
        } else if (i == 7) {
          dataTableVolumeOfPlasticUse.value = listReEstablish.value[i];
        } else {
          listTableFillLandStatus.add(listReEstablish.value[i]);
          _sumTableFillLandStatus = _sumTableFillLandStatus +
              double.parse(listReEstablish.value[i].totalCount!);
        }
      }
      dataTableSpreadSandToPipe.value = listDataSpreadSandTopipe;
      dataTableFillLandStatus.value = listTableFillLandStatus;
      sumSpreadSandToPipe.value = _sumpreadSandTopipe;
      sumTableFillLandStatus.value = _sumTableFillLandStatus;
    } else {
      listReEstablish.value = [
        DataTableWorking(
            id: 0,
            position: "Lắp đai",
            workName: "Vị trí lắp đai",
            type: "Trải cát lót ống",
            point: "lap_dat",
            order: 1,
            unit: "m3",
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 1,
            position: "Lắp đai",
            workName: "Vị trí lắp đai",
            type: "Trải cát lót ống",
            point: "lap_dat",
            order: 2,
            unit: "m3",
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 2,
            position: "Ống ngánh",
            workName: "Vị trí đường ống",
            type: "Trải cát lót ống",
            point: "ong_nhanh",
            order: 1,
            unit: "m3",
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 3,
            position: "Ống ngánh",
            workName: "Vị trí đường ống",
            type: "Trải cát lót ống",
            point: "ong_nhanh",
            order: 2,
            unit: "m3",
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 4,
            position: "Ống ngánh",
            workName: "Vị trí đường ống",
            type: "Trải cát lót ống",
            point: "ong_nhanh",
            order: 3,
            unit: "m3",
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 5,
            position: "Nhà dân",
            workName: "Vị trí nhà dân",
            type: "Trải cát lót ống",
            point: "nha_dan",
            order: 1,
            unit: "m3",
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 6,
            position: "Nhà dân",
            workName: "Vị trí nhà dân",
            type: "Trải cát lót ống",
            point: "nha_dan",
            order: 2,
            unit: "m3",
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 7,
            workName: "Khối lượng nhựa sử dụng tái lập tạm",
            unit: "kg",
            valueBag: 0,
            total: 0),
        DataTableWorking(
            id: 8,
            position: "Lắp đai",
            workName: "Vị trí lắp đai",
            type: "Lấp đất theo hiện trạng",
            point: "lap_dat",
            order: 1,
            unit: "m3",
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 9,
            position: "Lắp đai",
            workName: "Vị trí lắp đai",
            type: "Lấp đất theo hiện trạng",
            point: "lap_dat",
            order: 2,
            unit: "m3",
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 10,
            position: "Ống ngánh",
            workName: "Vị trí đường ống",
            type: "Lấp đất theo hiện trạng",
            point: "ong_nhanh",
            order: 1,
            unit: "m3",
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 11,
            position: "Ống ngánh",
            workName: "Vị trí đường ống",
            type: "Lấp đất theo hiện trạng",
            point: "ong_nhanh",
            order: 2,
            unit: "m3",
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
        DataTableWorking(
            id: 12,
            position: "Ống ngánh",
            workName: "Vị trí đường ống",
            type: "Lấp đất theo hiện trạng",
            point: "ong_nhanh",
            order: 3,
            unit: "m3",
            l: null,
            b: null,
            h: null,
            totalCount: "0"),
      ];
      dataTableVolumeOfPlasticUse.value = listReEstablish.value[7];
      int indexSpreadLapDai = 0;
      int indexSpreadOngNhanh = 2;
      int indexSpreadNhaDan = 5;

      int indexVolume = 7;
      int indexFilllandLapDai = 8;
      int indexFilllandOngNhanh = 10;
      listTextureInit.value.forEach((item) {
        if (item.type == "lap_dat") {
          if (item.textTure == "Đất, đá") {
            double value = (item.dai! * item.rong! * item.sau!);
            listReEstablish.value[indexFilllandLapDai].workName = item.textTure;
            listReEstablish.value[indexFilllandLapDai].l = item.dai;
            listReEstablish.value[indexFilllandLapDai].b = item.rong;
            listReEstablish.value[indexFilllandLapDai].h = item.sau!;
            listReEstablish.value[indexFilllandLapDai].totalCount =
                value.toStringAsFixed(3);
            indexFilllandLapDai++;
          }
          if (item.textTure != "") {
            double value = (item.dai! * item.rong! * item.sau!);
            listReEstablish.value[indexSpreadLapDai].workName = item.textTure;
            listReEstablish.value[indexSpreadLapDai].l = item.dai;
            listReEstablish.value[indexSpreadLapDai].b = item.rong;
            listReEstablish.value[indexSpreadLapDai].h = item.sau!;
            listReEstablish.value[indexSpreadLapDai].totalCount =
                value.toStringAsFixed(3);
            indexSpreadLapDai++;
          }
        } else if (item.type == "ong_nhanh") {
          if (item.textTure == "Đất, đá") {
            double value = (item.dai! * item.rong! * item.sau!);
            listReEstablish.value[indexFilllandOngNhanh].workName =
                item.textTure;
            listReEstablish.value[indexFilllandOngNhanh].l = item.dai;
            listReEstablish.value[indexFilllandOngNhanh].b = item.rong;
            listReEstablish.value[indexFilllandOngNhanh].h = item.sau!;
            listReEstablish.value[indexFilllandOngNhanh].totalCount =
                value.toStringAsFixed(3);
            indexFilllandOngNhanh++;
          }
          if (item.textTure != "") {
            double value = (item.dai! * item.rong! * item.sau!);
            listReEstablish.value[indexSpreadOngNhanh].workName = item.textTure;
            listReEstablish.value[indexSpreadOngNhanh].l = item.dai;
            listReEstablish.value[indexSpreadOngNhanh].b = item.rong;
            listReEstablish.value[indexSpreadOngNhanh].h = item.sau!;
            listReEstablish.value[indexSpreadOngNhanh].totalCount =
                value.toStringAsFixed(3);
            indexSpreadOngNhanh++;
          }
        } else if (item.type == "nha_dan") {
          if (item.textTure != "") {
            double value = (item.dai! * item.rong! * item.sau!);
            listReEstablish.value[indexSpreadNhaDan].workName = item.textTure;
            listReEstablish.value[indexSpreadNhaDan].l = item.dai;
            listReEstablish.value[indexSpreadNhaDan].b = item.rong;
            listReEstablish.value[indexSpreadNhaDan].h = item.sau!;
            listReEstablish.value[indexSpreadNhaDan].totalCount =
                value.toStringAsFixed(3);
            indexSpreadNhaDan++;
          }
        }
      });
      List<DataTableWorking> listDataSpreadSandTopipe = [];
      List<DataTableWorking> listTableFillLandStatus = [];
      double _sumpreadSandTopipe = 0.0;
      double _sumTableFillLandStatus = 0.0;
      for (int i = 0; i < listReEstablish.value.length; i++) {
        if (i != 7) {
          listReEstablish.value[i].totalCount =
          listReEstablish.value[i].totalCount! == "NaN" ||
              listReEstablish.value[i].totalCount! == "null"
              ? "0"
              : listReEstablish.value[i].totalCount!;
          if (i < 7) {
            listDataSpreadSandTopipe.add(listReEstablish.value[i]);
            _sumpreadSandTopipe = _sumpreadSandTopipe +
                double.parse(listReEstablish.value[i].totalCount!);
          } else if (i == 7) {
            dataTableVolumeOfPlasticUse.value = listReEstablish.value[i];
          } else {
            listTableFillLandStatus.add(listReEstablish.value[i]);
            _sumTableFillLandStatus = _sumTableFillLandStatus +
                double.parse(listReEstablish.value[i].totalCount!);
          }
        }
      }
      dataTableSpreadSandToPipe.value = listDataSpreadSandTopipe;
      dataTableFillLandStatus.value = listTableFillLandStatus;
      sumSpreadSandToPipe.value = _sumpreadSandTopipe;
      sumTableFillLandStatus.value = _sumTableFillLandStatus;
    }
  }

  onChangeDigging(DataTableWorking value) {
    for (int i = 0; i < listDigToRoad.value.length; i++) {
      if (listDigToRoad.value[i].id == value.id) {
        if (value.l != null && value.b != null && value.h != null) {
          value.totalCount =
              (value.l! * value.b! * value.h!).toStringAsFixed(3);
        }
        listDigToRoad.value[i] = value;
        break;
      }
    }
    List<DataTableWorking> listDataDiggingUp = [];
    List<DataTableWorking> listDataDig = [];
    double _sumDiggingUp = 0.0;
    double _sumDig = 0.0;
    for (int i = 0; i < listDigToRoad.value.length; i++) {
      listDigToRoad.value[i].totalCount =
      listDigToRoad.value[i].totalCount! == "NaN" ||
          listDigToRoad.value[i].totalCount! == "null"
          ? "0"
          : listDigToRoad.value[i].totalCount!;
      if (i < 5) {
        listDataDiggingUp.add(listDigToRoad.value[i]);
        _sumDiggingUp =
            _sumDiggingUp + double.parse(listDigToRoad.value[i].totalCount!);
      } else {
        listDataDig.add(listDigToRoad.value[i]);
        _sumDig = _sumDig + double.parse(listDigToRoad.value[i].totalCount!);
      }
    }
    dataTableDiggingUp.value = listDataDiggingUp;
    dataTableDig.value = listDataDig;
    sumDiggingUp.value = _sumDiggingUp;
    sumDig.value = _sumDig;
  }

  showDialogMaterialDefault(BuildContext context) {
    ListModel select = Constant.listMaterialDefault.first;
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Vật tư thi công mẫu"),
            scrollable: true,
            content: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowSpinerModel(
                    title: "Danh sách",
                    items: Constant.listMaterialDefault,
                    lable: select.label,
                    onChanged: (item) {
                      select = item;
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(120, 40),
                          backgroundColor: Colors.blue,
                          textStyle: TextStyle(color: Colors.white),
                        ),
                        onPressed: () {
                          setMaterialDefaul(select);

                          Navigator.pop(context);
                        },
                        child: Text("Xác nhận")),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            fixedSize: Size(120, 40),
                            backgroundColor: Colors.orangeAccent),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Hủy")),
                  ],
                )
              ],
            ),
          );
        });
  }


  setMaterialDefaul(ListModel item) {
    String materialDefaul = item.value;
    if (materialDefaul == '') {
      listMaterialSurey.value = [];
    } else {
      getDataMaterial(materialDefaul);
    }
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
class PhaseFile {
  final File file;
  final String phase;
  PhaseFile({required this.file, required this.phase});
}
class PhotoItem {
  final XFile? newFile;
  final String? oldUrl;
  final String? oldUuid;

  PhotoItem({this.newFile, this.oldUrl, this.oldUuid});

  bool get isNew => newFile != null;
}