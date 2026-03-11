import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dichvucapnuoc/constants/constant.dart';
import 'package:dichvucapnuoc/controls/login_controller.dart';
import 'package:dichvucapnuoc/controls/material_controller.dart';
import 'package:dichvucapnuoc/controls/user_controller.dart';
import 'package:dichvucapnuoc/models/ListModel.dart';
import 'package:dichvucapnuoc/models/contract_model.dart';
import 'package:dichvucapnuoc/models/fullcontract_model.dart';
import 'package:dichvucapnuoc/models/locationModel.dart';
import 'package:dichvucapnuoc/models/material_model.dart';
import 'package:dichvucapnuoc/models/materialsurvey_model.dart';
import 'package:dichvucapnuoc/models/peachbucket_model.dart';
import 'package:dichvucapnuoc/models/survey_model.dart';
import 'package:dichvucapnuoc/screen/survey/survey_screen.dart';
import 'package:dichvucapnuoc/services/contracts_service.dart';
import 'package:dichvucapnuoc/services/survey_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:dichvucapnuoc/models/dma_model.dart';
import 'package:dichvucapnuoc/services/survey_service.dart';

class SurveyController extends GetxController {
  RxBool isLoading = false.obs;
  MaterialContrller materialCtl = Get.find();
  LoginController loginCtl = Get.find();
  UserController userCtl = Get.find();
  RxList<ContractData> listContract = <ContractData>[].obs;
  List<ContractData> listContractSave = <ContractData>[];
  Rx<FullContractData> contractSelect = FullContractData().obs;
  RxList<PeachBucketRow> listTextureInit = <PeachBucketRow>[].obs;
  RxList<MaterialData> listMaterialSurey = <MaterialData>[].obs;
  Rx<MaterialData> materialData = MaterialData().obs;
  RxList<XFile> listFilePictreAdd = <XFile>[].obs;

  Rx<LocationModel> locationData = LocationModel().obs;

  // data khao sat
  RxBool contract_is_trouble = false.obs;
  RxBool contract_trouble_reason_other = false.obs;
  String contract_trouble_reason = "";

  String contract_fee_value = "miễn phí";
  String pipe_size_value = "15mm";
  String dma_code = "";
  String street_frontage_value = Constant.listStreetFrontage.first.value;
  RxString default_pipe_value = Constant.listDefaultPipe.first.value.obs;
  String pipe_type_value = Constant.listPipeTypes.first;
  String street_texture_value = "";
  String street_texture_digging_value = "";
  String material_information = "";
  String page_survey_note = "";
  bool no_need_permission = false;
  RxString book_code = "".obs;

  var listDMA = <DmaModel>[].obs;
  var isLoadingDMA = false.obs;

  Future<void> fetchDMAList(String fullName) async {
    isLoadingDMA.value = true;
    listDMA.value = await SurveyService.getListDMAByUser(fullName);
    isLoadingDMA.value = false;
  }

  double latitude = 0.0;
  double longitude = 0.0;

  SetFilePicture(XFile file) {
    isLoading.value = true;
    listFilePictreAdd.value.add(file);
    isLoading.value = false;
  }

  DeleteFileReplace(XFile file) async {
    isLoading.value = true;
    listFilePictreAdd.value.remove(file);
    isLoading.value = false;
  }

  getAllContractSurvey() {
    isLoading.value = true;
    ContractsService.getContractsSurvey().then((value) {
      if (!value.error!) {
        listContract.value = value.data!.contracts!;
        listContractSave = value.data!.contracts!;
      } else {
        if (value.message == "forbidden") {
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
        if (value.data?.streetTextureValue == null &&
            value.data?.streetTextureDiggingValue == null) {
          listTextureInit.value = [
            PeachBucketRow(
                dai: 0, rong: 0, sau: 0, textTure: "", type: "ong_cai"),
            PeachBucketRow(
                dai: 0, rong: 0, sau: 0, textTure: "", type: "dau_noi"),
            PeachBucketRow(
                dai: 0, rong: 0, sau: 0, textTure: "", type: "lap_dat"),
            PeachBucketRow(
                dai: 0, rong: 0, sau: 0, textTure: "", type: "ong_nhanh"),
            PeachBucketRow(
                dai: 0, rong: 0, sau: 0, textTure: "", type: "nha_dan"),
          ];
        }

        contract_is_trouble.value = false;
        contract_trouble_reason_other.value = false;
        contract_trouble_reason = "";

        contract_fee_value = "miễn phí";
        pipe_size_value = "15mm";
        dma_code = "";
        street_frontage_value = Constant.listStreetFrontage.first.value;
        default_pipe_value.value = Constant.listDefaultPipe.first.value;

        if (value.data?.defaultPipeValue == "true") {
          setDefaultPipeValue(ListModel(label: 'Có ống cái', value: 'true'));
          default_pipe_value.value = "false";
        } else {
          setDefaultPipeValue(ListModel(label: 'Không có', value: 'false'));
          default_pipe_value.value = "true";
        }
        pipe_type_value = Constant.listPipeTypes.first;
        street_texture_value = "";
        street_texture_digging_value = "";
        material_information = "";
        page_survey_note = "";
        no_need_permission = false;
        book_code.value = value.data!.bookCode ?? "";

        double latitude = 0.0;
        double longitude = 0.0;
        if (contractSelect.value.contractType != "Gắn mới") {
          contract_fee_value = "có phí";
        }

        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SurveyScreen(),
            )).then(onGoBack);
      } else {
        if (value.message == "forbidden") {
          userCtl.pageChange(page: Constant.loginScreen, title: "login");
        }
      }
    });
  }

  onGoBack(dynamic value) async {
    listTextureInit.value = [];
    listMaterialSurey.value = [];
    locationData.value = LocationModel(longtitude: null, latitude: null);
    contractSelect.value = FullContractData();

    listFilePictreAdd.value = [];
    getAllContractSurvey();
  }

  acceptSurvey(BuildContext context) async {
    SurveyModel dataSurvey = SurveyModel();
    dataSurvey = getDataAcceptSurvey(dataSurvey);
    if (checkAcceptSurvey(context, dataSurvey)) {
      SurveyService().acceptSurvey(model: dataSurvey).then((value) => {
            if (!value.error!)
              {Navigator.pop(context)}
            else
              {showAlertDialog(context, "Lõi! \r\nKhông gửi được dữ liệu")}
          });
    }
  }

  SurveyModel getDataAcceptSurvey(SurveyModel dataSurvey) {
    dataSurvey.contract_is_trouble = contract_is_trouble.value;
    dataSurvey.contract_trouble_reason = contract_trouble_reason;

    dataSurvey.contract_fee_value = contract_fee_value;
    dataSurvey.pipe_size_value = pipe_size_value;
    dataSurvey.dma_code = dma_code;
    dataSurvey.street_frontage_value = street_frontage_value;
    dataSurvey.default_pipe_value = default_pipe_value.value;
    dataSurvey.pipe_type_value = pipe_type_value;
    dataSurvey.book_code = book_code.value;
    dataSurvey.no_need_permission = no_need_permission;
    dataSurvey.page_survey_note = page_survey_note;

    dataSurvey = getStreetTextureDigging(dataSurvey);
    dataSurvey = getStreetTextureValue(dataSurvey);
    dataSurvey = getMaterialInfo(dataSurvey);

    if ((locationData.value != null &&
        locationData.value.latitude != null &&
        locationData.value.longtitude != null)) {
      dataSurvey.longitude = locationData.value.longtitude;
      dataSurvey.latitude = locationData.value.latitude;
    }

    List<File> listFile = [];
    listFilePictreAdd.value.forEach((file) {
      listFile.add(File(file.path));
    });
    dataSurvey.files = listFile;
    dataSurvey.confirm_person = loginCtl.dataLogin.value.fullName;
    dataSurvey.confirm_person_department =
        loginCtl.dataLogin.value.departmentName;
    dataSurvey.contract_uuid = contractSelect.value.contractUuid;

    return dataSurvey;
  }

  bool checkAcceptSurvey(BuildContext context, SurveyModel dataSurvey) {
    bool status = false;
    if (dataSurvey.contract_is_trouble == true) {
      if (dataSurvey.contract_trouble_reason == "") {
        showAlertDialog(context, "Lõi! \r\nVui lòng nhập lý do trở ngại");
        return status;
      }
    } else {
      if (dataSurvey.dma_code == "") {
        showAlertDialog(context, "Lõi! \r\nVui lòng nhập dma");
        return status;
      }

      if (dataSurvey.book_code == "") {
        showAlertDialog(context,
            "Lõi! \r\nVui lòng nhập địa chỉ nhà kế bên để lấy danh bạ");
        return status;
      }

      String peachBucketNoti = "";
      for (int i = 0; i < listTextureInit.value.length; i++) {
        PeachBucketRow item = listTextureInit.value[i];
        if (item.textTure == "" &&
            (item.dai! > 0 || item.rong! > 0 || item.sau! > 0)) {
          peachBucketNoti = "Lõi! \r\nVui lòng chọn kết cấu " + item.type!;
          break;
        }
      }
      ;
      if (peachBucketNoti != "") {
        showAlertDialog(context, peachBucketNoti);
        return status;
      }
      if (!(locationData.value != null &&
          locationData.value.latitude != null &&
          locationData.value.longtitude != null)) {
        showAlertDialog(context, "Lõi! \r\nVui lòng chọn vị trí google");
        return status;
      }
      status = true;
    }
    return status;
  }

  Future<File> saveImageToFile(Uint8List imageBytes) async {
    final directory = await getApplicationDocumentsDirectory();
    var filePath = '${directory.path}/gis.png';
    File file = await File(filePath).create();
    await file.writeAsBytes(imageBytes);
    //  fileImageGis.value = file;
    return file;
  }

  SurveyModel getStreetTextureDigging(SurveyModel dataSurvey) {
    var listData = [];
    listTextureInit.value.forEach((item) {
      if (item.type == "ong_cai") {
        var data = OngCai(dai: item.dai, rong: item.rong, sau: item.sau);
        var dataPeachBucket = PeachBucketOngCaiModel(ongcai: data);
        listData.add(dataPeachBucket);
      } else if (item.type == "dau_noi") {
        var data = DauNoi(dai: item.dai, rong: item.rong, sau: item.sau);
        var dataPeachBucket = PeachBucketDauNoiModel(daunoi: data);
        listData.add(dataPeachBucket);
      } else if (item.type == "lap_dat") {
        var data = LapDat(dai: item.dai, rong: item.rong, sau: item.sau);
        var dataPeachBucket = PeachBucketLapDatModel(lapdat: data);
        listData.add(dataPeachBucket);
      } else if (item.type == "ong_nhanh") {
        var data = OngNhanh(dai: item.dai, rong: item.rong, sau: item.sau);
        var dataPeachBucket = PeachBucketOngNhanhModel(ongnhanh: data);
        listData.add(dataPeachBucket);
      } else if (item.type == "nha_dan") {
        var data = NhaDan(dai: item.dai, rong: item.rong, sau: item.sau);
        var dataPeachBucket = PeachBucketNhaDanModel(nhadan: data);
        listData.add(dataPeachBucket);
      }
    });
    const JsonEncoder encoder = JsonEncoder();
    String json_ = encoder.convert(listData);
    dataSurvey.street_texture_digging_value = json_;
    return dataSurvey;
  }

  SurveyModel getMaterialInfo(SurveyModel dataSurvey) {
    List<MaterialSurveyModel> listData = [];
    listMaterialSurey.value.forEach((item) {
      listData.add(MaterialSurveyModel(
          activeId: item.productId, productQuantity: item.productQuantity));
    });
    const JsonEncoder encoder = JsonEncoder();
    String json_ = encoder.convert(listData);
    dataSurvey.material_information = json_;
    return dataSurvey;
  }

  SurveyModel getStreetTextureValue(SurveyModel dataSurvey) {
    var listData = [];
    listTextureInit.value.forEach((item) {
      listData.add(item.textTure);
    });
    const JsonEncoder encoder = JsonEncoder();
    String json_ = encoder.convert(listData);
    dataSurvey.street_texture_value = json_;
    return dataSurvey;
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

  setFeeValue(String value) {
    contract_fee_value = value;
  }

  setPipeSizeValue(String value) {
    pipe_size_value = value;
  }

  setDmaCode(String value) {
    dma_code = value;
  }

  setNote(String value) {
    page_survey_note = value;
  }

  setSTreetFrontageValue(ListModel item) {
    street_frontage_value = item.value;
  }

  setDefaultPipeValue(ListModel item) {
    if (item.label == "Có ống cái") {
      default_pipe_value.value = "true";
      listTextureInit.value = [
        PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "lap_dat"),
        PeachBucketRow(
            dai: 0, rong: 0, sau: 0, textTure: "", type: "ong_nhanh"),
        PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "nha_dan"),
      ];
    } else {
      default_pipe_value.value = "false";
      listTextureInit.value = [
        PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "ong_cai"),
        PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "dau_noi"),
        PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "lap_dat"),
        PeachBucketRow(
            dai: 0, rong: 0, sau: 0, textTure: "", type: "ong_nhanh"),
        PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "nha_dan"),
      ];
    }
  }

  setPipeTypeValue(String value) {
    pipe_type_value = value;
  }

  getBookCodeGM(String value) {
    if (value.length >= 11) {
      //print(value[0]);
      String nextBookCode = value.substring(0, 7);
      SurveyService.getMaxBookCode(nextBookCode).then((value) => {
            if (value.status == 1)
              {book_code.value = nextBookCode + value.maxNumb!}
          });
    }
  }

  setBookCode(String value) {}

  setNoNeedPermission(String value) {
    if (value == "Có xin phép") {
      no_need_permission = false;
    } else {
      no_need_permission = true;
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
  addMaterial(){
  }

  setMaterialDefaul(ListModel item) {
    String materialDefaul = item.value;
    if (materialDefaul == '') {
      listMaterialSurey.value = [];
    } else {
      getDataMaterial(materialDefaul);
    }
  }

  getDataMaterial(String dataJsonMaterial) {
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

  RxBool isLoadingLocation = false.obs;

  getLocation() async {
    try {
      isLoadingLocation.value = true;
      _determinePosition().then((value) {
        locationData.value = LocationModel(
            latitude: value.latitude!, longtitude: value.longitude!);
        isLoadingLocation.value = false;
      });
    } catch (e) {
      isLoadingLocation.value = false;
    }
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled don't continue
      // accessing the position and request users of the
      // App to enable the location services.
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Permissions are denied, next time you could try
        // requesting permissions again (this is also where
        // Android's shouldShowRequestPermissionRationale
        // returned true. According to Android guidelines
        // your App should show an explanatory UI now.
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    // When we reach here, permissions are granted and we can
    // continue accessing the position of the device.
    return await Geolocator.getCurrentPosition();
  }

  RxString typeSearch = Constant.listSearch.first.obs;

  chooseTypeSearch(String type) {
    typeSearch.value = type;
  }

  String? customerAddress = "";
  String? customerStreet = "";

  searchContrach(String value) {
    if (value == "") {
      listContract.value = listContractSave;
    } else {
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
    } else {
      if (type == "Address") {
        customerAddress = value;
      } else if (type == "Street") {
        customerStreet = value;
      }
      var listContractSearch1 = listContractSave;
      if (customerAddress != "") {
        listContractSearch1 = listContractSave
            .where((item) =>
                item.customerAddress!.contains(customerAddress!.toUpperCase()))
            .toList();
      }
      var listContractSearch = listContractSearch1;
      if (customerStreet != "") {
        listContractSearch = listContractSearch1
            .where((item) =>
                item.customerStreet!.contains(customerStreet!.toUpperCase()))
            .toList();
      }
      listContract.value = listContractSearch;
    }
  }
}
