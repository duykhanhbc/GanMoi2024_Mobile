import 'dart:io';

import 'package:dichvucapnuoc/constants/constant.dart';
import 'package:dichvucapnuoc/controls/material_controller.dart';
import 'package:dichvucapnuoc/models/ListModel.dart';
import 'package:dichvucapnuoc/models/material_model.dart';
import 'package:dichvucapnuoc/models/peachbucket_model.dart';
import 'package:dichvucapnuoc/shares/component/card_customer.dart';
import 'package:dichvucapnuoc/shares/component/card_location.dart';


import 'package:dichvucapnuoc/shares/component/row_material.dart';
import 'package:dichvucapnuoc/shares/component/row_peachbucket.dart';
import 'package:dichvucapnuoc/shares/component/row_spiner.dart';
import 'package:dichvucapnuoc/shares/component/row_spinermodel.dart';
import 'package:dichvucapnuoc/shares/component/row_spinnersearch.dart';
import 'package:dichvucapnuoc/shares/component/row_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../controls/survey_controller.dart';

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});

  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {
  SurveyController surveyCtl = Get.find();
  MaterialContrller materialCtl = Get.find();
  late String no_need_permission = "Có xin phép";



  getPictureCameraAndGallery(ImageSource source) async{
    try{
      final image = await ImagePicker().pickImage(source: source);
      if(image ==null) return;
      surveyCtl.SetFilePicture(image);
    }on PlatformException catch(error){
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    surveyCtl.fetchDMAList(surveyCtl.loginCtl.dataLogin.value.fullName ?? "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
            onPressed: () {
              Navigator.pop(context);
            },
            color: Colors.black),
        title:  Text("Khảo sát"),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Container(
          decoration:  BoxDecoration(
              borderRadius: BorderRadius.only(topLeft: Radius.circular(10.0))),
          child: Center(
            child: Container(
              margin:  EdgeInsets.all(5.0),
              child: Column(
                children: [
                  CarCustomer(
                      title: "Thông tin khách hàng",
                      constract: surveyCtl.contractSelect.value),
                   SizedBox(
                    height: 10,
                  ),
                  // Khao sat

                  Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    margin: const EdgeInsets.only(top: 10.0),
                    height: 40,
                    decoration: const BoxDecoration(
                        color: Color.fromARGB(255, 172, 207, 236),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        )),
                    child: const Text("Khảo sát",
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold)),
                  ),
                  RowSpiner(
                    title: "Trạng thái hồ sơ",
                    values: Constant.statusContracts,
                    onChanged: (value) {
                      surveyCtl.setTrouble(value);
                    },
                    value:  surveyCtl.contract_is_trouble.value  ==true?"Trở ngại":"Bình thường",
                  ),
                  Obx(()=>
                       surveyCtl.contract_is_trouble.value  == true
                        ? RowSpiner(
                            title: "Lý do trở ngại",
                            values: Constant.listTroubleSurvey,
                            onChanged: (value) {
                              surveyCtl.setTroubleReason(value);
                            },
                         value: surveyCtl.contract_trouble_reason,
                          )
                        :  SizedBox(),
                  ),
                  Obx(() => surveyCtl.contract_trouble_reason_other.value ==true
                      ? RowTextField(
                          title: "Lý do khác",
                          inputType: TextInputType.text,
                          onChanged: (value) {
                            surveyCtl.setTroubleReasonOther(value);
                          },
                        value: surveyCtl.contract_trouble_reason,
                        )
                      :  SizedBox()
                  ),
                  RowSpiner(
                    title: "Phí hồ sơ",
                    values: Constant.freeContracts,
                    value: surveyCtl.contract_fee_value,
                    onChanged: (value) {
                      surveyCtl.setFeeValue(value);
                    },
                  ),
                  RowSpiner(
                    title: "Kích thước ĐH",
                    values: Constant.listSizeWaterMeter,
                    value: surveyCtl.pipe_size_value,
                    onChanged: (value) {
                      surveyCtl.setPipeSizeValue(value);
                    },
                  ),
                  Obx(() {
                    if (surveyCtl.isLoadingDMA.value) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    List<String> dmaValues = surveyCtl.listDMA.value.isNotEmpty
                        ? surveyCtl.listDMA.value.map((e) => e.areaCode ?? "").toList()
                        : [""];

                    return RowSpiner(
                      title: "DMA",
                      values: dmaValues,
                      value: surveyCtl.dma_code.isEmpty ? dmaValues.first : surveyCtl.dma_code,
                      onChanged: (value) {
                        surveyCtl.setDmaCode(value);
                      },
                    );
                  }),

                  RowSpinerModel(
                    title: "Vị trí",
                    items: Constant.listStreetFrontage,
                    onChanged: (value) {
                      surveyCtl.setSTreetFrontageValue(value);
                    },
                  ),

                  RowSpinerModel(
                    title: "Ống cái",
                    items: Constant.listDefaultPipe,

                    onChanged: (value) {
                      surveyCtl.setDefaultPipeValue(value);
                    },
                  ),
                Obx(()=>  surveyCtl.default_pipe_value.value == "true"
                      ? RowSpiner(
                          title: "Cỡ ống",
                          values: Constant.listPipeTypes,
                          onChanged: (value) {
                            surveyCtl.setPipeTypeValue(value);
                          },
                        )
                      : const Padding(padding: EdgeInsets.all(0)),
                ),
                  Obx(()=>
                  surveyCtl.contractSelect.value.contractType == "Gắn mới"
                      ? RowTextField(
                          title: "Danh bạ kế bên",
                          inputType: TextInputType.text,
                          enable: true,
                          onChanged: (value) {
                            surveyCtl.getBookCodeGM(value);
                          },
                        )
                      : const SizedBox(),
                  ),
                  Obx(
                    () => RowTextField(
                      title: "Mã danh bạ",
                      inputType: TextInputType.text,
                      enable: false,
                      value: surveyCtl.contractSelect.value.contractType ==
                              "Gắn mới"
                          ? surveyCtl.book_code.value
                          : surveyCtl.contractSelect.value.bookCode,
                      onChanged: (value) {
                      },
                    ),
                  ),
                  RowSpiner(
                    title: "Xin phép thi công",
                    values: Constant.listPermissionConstruction,
                    onChanged: (value) {
                     surveyCtl.setNoNeedPermission(value);
                    },
                  ),
                  // Phui dao
                  Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    margin: const EdgeInsets.only(top: 10.0),
                    height: 40,
                    decoration: const BoxDecoration(
                        color: Color.fromARGB(255, 172, 207, 236),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        )),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Phui đào khảo sát",
                            style: const TextStyle(
                                fontSize: 17, fontWeight: FontWeight.bold)),
                        Row(
                          children: [
                            IconButton(
                                onPressed: () {
                                    showDialogPeachBucket();
                                },
                                icon: const Icon(Icons.add_box)),

                          ],
                        )
                      ],
                    )
                  ),

                  Obx(() => Container(
                        height: surveyCtl.listTextureInit.value.length * 50,
                        child: ListView.builder(
                            itemCount: surveyCtl.listTextureInit.value.length,
                            itemBuilder: (BuildContext context, int index) {
                              return RowPeachBucket(
                                rowPeachBucket:
                                    surveyCtl.listTextureInit.value[index],
                                posision: index,
                                onChangedEdit: (value) {
                                  surveyCtl.onChangeEditPeachBucket(
                                      value, index);
                                },

                                onChangedDelete:
                                    surveyCtl.onChangeDeletePeachBucket,
                              );
                            }),
                      )),
                  // Vat tu
                  Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    margin: const EdgeInsets.only(top: 10.0),
                    height: 40,
                    decoration: const BoxDecoration(
                        color: Color.fromARGB(255, 172, 207, 236),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        )),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Vật tư dự toán",
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.bold)),
                        Row(
                          children: [
                            IconButton(
                                onPressed: () {
                                  showDialogAddMaterial();
                                },
                                icon: const Icon(Icons.add_box)),
                            IconButton(
                                onPressed: () {
                                  showDialogMaterialDefault();
                                },
                                icon: const Icon(Icons.credit_card))
                          ],
                        )

                      ],
                    ),
                  ),
                  Obx(
                    () => Container(
                      height: surveyCtl.listMaterialSurey.value.length * 60,
                      child: ListView.builder(
                        itemCount: surveyCtl.listMaterialSurey.value.length,
                        itemBuilder: (BuildContext context, int index) {
                          return RowMaterial(
                            onChangedEdit: (value){
                              showDialogEditMaterial(value,index);
                            },
                            onChangedDelete: surveyCtl.onChangeDeleteMaterial,
                            materialData:
                                surveyCtl.listMaterialSurey.value[index],
                            posision: index,
                          );
                        },
                      ),
                    ),
                  ),
                  Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    margin: const EdgeInsets.only(top: 10.0),
                    height: 40,
                    decoration: const BoxDecoration(
                        color: Color.fromARGB(255, 172, 207, 236),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        )),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Vị trí Google",
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.bold)),
                        IconButton(
                            onPressed: () {
                              /*
                              Navigator.push(context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        CardviewGis(),
                                  ));

                               */
                            }, icon: const Icon(Icons.fmd_good))
                      ],
                    ),
                  ),
                  Container(
                    child: CardLocation(),
                  ),

                  /*
                  Container(
                    child:  Obx(()=>Image(
                      image: FileImage(File(surveyCtl.fileImageGis.value.path),))),
                  ),


                   */

                  Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    margin: const EdgeInsets.only(top: 10.0),
                    height: 40,
                    decoration: const BoxDecoration(
                        color: Color.fromARGB(255, 172, 207, 236),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        )),
                    child: const Text("Chụp ảnh khảo sát",
                        style: TextStyle(
                            fontSize: 17, fontWeight: FontWeight.bold)),
                  ),

                  Container(
                    width: double.infinity,
                    alignment: Alignment.centerLeft,

                    padding: EdgeInsets.only(
                        top: 10, left: 10, right: 10, bottom: 25),
                    // decoration: BackGroundImage.backGroundTabCustomer,
                    child: Column(
                      children: [
                        Container(
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: ElevatedButton(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Text(
                                        "Chụp",
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Icon(
                                        Icons.camera_alt_sharp,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                  onPressed: () {
                                      getPictureCameraAndGallery(  ImageSource.camera);
                                  },
                                  style: ElevatedButton.styleFrom(
                                      minimumSize: Size.fromHeight(50),
                                      backgroundColor: Color(0xFF1182C6),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(20))),
                                ),
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              Expanded(
                                flex: 1,
                                child: ElevatedButton(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      Text(
                                        "Máy",
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Icon(
                                        Icons.perm_media_sharp,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                  onPressed: () {
                                     getPictureCameraAndGallery(ImageSource.gallery);
                                  },
                                  style: ElevatedButton.styleFrom(
                                      minimumSize: Size.fromHeight(50),
                                      backgroundColor: Color(0xFF1182C6),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(20))),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            Obx(() => surveyCtl.isLoading.value ? CircularProgressIndicator():
                            Container(
                              margin: EdgeInsets.only(top: 10),
                              width: double.infinity,
                              height: 125,
                              padding: EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                border: Border.all(width: 1),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: GridView.builder(
                                itemCount: surveyCtl.listFilePictreAdd.value.length,
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    crossAxisSpacing: 5,
                                    mainAxisSpacing:  5
                                ),
                                itemBuilder: (context, index) {
                                  return GestureDetector(

                                    onLongPress: (){
                                      showAlertDialogDeletePicture(context, surveyCtl.listFilePictreAdd.value[index]);
                                    } ,

                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        border: Border.all(width: 1,color: Colors.black,)

                                      ),
                                      child:  Image.file(
                                        File( surveyCtl.listFilePictreAdd.value[index].path),
                                        fit: BoxFit.fill,
                                      ),


                                    ),


                                  );
                                },
                              ),
                            ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Container(
                    child: RowTextField(
                      title: "Ghi chú",
                      inputType: TextInputType.text,
                      value: surveyCtl.page_survey_note,
                      onChanged: (value) {
                        surveyCtl.setNote(value);
                      },
                    ),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Container(
                   width: 200,
                    child: ElevatedButton(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            "Xác nhận",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                          Icon(
                            Icons.send_and_archive_outlined,
                            color: Colors.white,
                          ),
                        ],
                      ),
                      onPressed: () {
                          surveyCtl.acceptSurvey(context);
                      },
                      style: ElevatedButton.styleFrom(
                          minimumSize: Size.fromHeight(50),
                          backgroundColor: Color(0xFF1182C6),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20))),
                    ),

                  ),
                  SizedBox(
                    height: 50,
                  )
                ],
              ),
            ),
          ),
        ),
      )),
    );
  }
  showDialogPeachBucket() {
    PeachBucketRow typeAdd = PeachBucketRow(
      sau: 0,
      rong: 0,
      dai: 0,
      textTure: "",
      type: "Ống cái"
    );
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Thêm phui đào"),
            scrollable: true,
            content: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowSpiner(
                    title: "Phui đào",
                    values: Constant.peachBucket,
                    value: typeAdd.type,
                    onChanged: (value) {
                      setState(() {
                        typeAdd.type = value;
                      });
                    },
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowSpiner(
                    title: "Kết cấu",
                    values: Constant.roadTextures,
                    value: typeAdd.textTure,
                    onChanged: (value) {
                      setState(() {
                        typeAdd.textTure = value;
                      });
                    },
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowTextField(
                    title: "Dài",
                    value: typeAdd.dai!.toString(),
                    inputType: TextInputType.number,
                    onChanged: (value) {
                      setState(() {
                        typeAdd.dai =
                            double.tryParse(value != "" ? value : "0");
                      });
                    },
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowTextField(
                    title: "Rộng",
                    value: typeAdd.rong!.toString(),
                    inputType: TextInputType.number,
                    onChanged: (value) {
                      setState(() {
                        typeAdd.rong =
                            double.tryParse(value != "" ? value : "0");
                      });
                    },
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowTextField(
                    title: "Sâu",
                    inputType: TextInputType.number,
                    value:typeAdd.sau!.toString(),
                    onChanged: (value) {
                      setState(() {
                        typeAdd.sau =
                            double.tryParse(value != "" ? value : "0");
                      });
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
                          surveyCtl.onChangeAddPeachBucket(typeAdd);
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
  showDialogMaterialDefault() {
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
                      setState(() {
                        select = item;
                      });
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
                          surveyCtl.setMaterialDefaul(select);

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

  showDialogEditMaterial(MaterialData material, int index) {
    surveyCtl.materialData.value = material;
    String productQuantity = material.productQuantity!.toString();
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Điều chỉnh vật tư"),
            scrollable: true,
            content: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: Obx(
                    () => RowSpinerSearch(
                      title: "Mã vật tư",
                      values: surveyCtl.materialCtl.listProductCode.value,
                      value: surveyCtl.materialData.value.productCode!,
                      onChanged: (value) {
                        var dataFind = surveyCtl.materialCtl.materials.value
                            .firstWhere((item) => item.productCode! == value);
                        surveyCtl.materialData.value = dataFind;
                      },
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: Obx(
                    () => RowSpinerSearch(
                      title: "Tên vật tư",
                      value: surveyCtl.materialData.value.productName!,
                      values: surveyCtl.materialCtl.listProductName.value,
                      onChanged: (value) {
                        var dataFind = surveyCtl.materialCtl.materials.value
                            .firstWhere((item) => item.productName! == value);
                        surveyCtl.materialData.value = dataFind;
                      },
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowTextField(
                    title: "Số lượng",
                    value: productQuantity,
                    inputType: TextInputType.number,
                    onChanged: (value) {
                      setState(() {
                        productQuantity = value;
                      });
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
                          surveyCtl.materialData.value.productQuantity = double.tryParse( productQuantity);
                          surveyCtl.onChangeEditMaterial(index);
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
  showDialogAddMaterial() {
    surveyCtl.materialData.value = MaterialData(
      productQuantity: 1,
      productCode:   surveyCtl.materialCtl.listProductCode.first,
      productName: surveyCtl.materialCtl.listProductName.value.first
    );
    String productQuantity =  surveyCtl.materialData.value.productQuantity!.toString();
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text("Thêm vật tư"),
            scrollable: true,
            content: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: Obx(
                        () => RowSpinerSearch(
                      title: "Mã vật tư",
                      values: surveyCtl.materialCtl.listProductCode.value,
                      value: surveyCtl.materialData.value.productCode!,
                      onChanged: (value) {
                        surveyCtl.materialData.value= surveyCtl.materialCtl.materials.value
                            .firstWhere((item) => item.productCode! == value);

                      },
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: Obx(
                        () => RowSpinerSearch(
                      title: "Tên vật tư",
                      value: surveyCtl.materialData.value.productName??"",
                      values: surveyCtl.materialCtl.listProductName.value,
                      onChanged: (value) {
                        surveyCtl.materialData.value = surveyCtl.materialCtl.materials.value
                            .firstWhere((item) => item.productName! == value);

                      },
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 5),
                  child: RowTextField(
                    title: "Số lượng",
                    value: productQuantity,
                    inputType: TextInputType.number,
                    onChanged: (value) {
                      setState(() {
                        productQuantity = value;
                      });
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
                          surveyCtl.materialData.value.productQuantity = double.tryParse( productQuantity);
                          surveyCtl.onChangeAddMaterial();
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

  showAlertDialogDeletePicture(BuildContext context,XFile file) {
    // set up the buttons
    Widget cancelButton = OutlinedButton(
      child: Text("Hủy"),

      onPressed:  () {
        Navigator.of(context, rootNavigator: true).pop();
      },

    );
    Widget continueButton = OutlinedButton(
      child: Text("Xoá ảnh"),
      onPressed:  () {
        surveyCtl.DeleteFileReplace(file);
        Navigator.of(context, rootNavigator: true).pop();
      },
    );

    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text("Thông báo"),
      content: Wrap(
        children: [
          Container(
            margin: EdgeInsets.only(bottom: 10),
              child: Text("Bạn muốn xóa ảnh này?")),
           Container(

             child: Image.file(File(file.path)),)
        ],
      ),

      actions: [
        cancelButton,
        continueButton,
      ],
    );

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }
}

showAlertDialog(BuildContext context, String content) {
  // Create button
  Widget okButton = ElevatedButton(
    child: Text("Xác nhận"),
    onPressed: () {
      Navigator.of(context).pop();
    },
  );

  // Create AlertDialog
  AlertDialog alert = AlertDialog(
    title: Text("Thông báo"),
    content: Text(content),
    actions: [
      okButton,
    ],
  );

  // show the dialog
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}

class RowTab extends StatelessWidget {
  const RowTab({super.key, required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: Row(
        children: [
          Flexible(
            flex: 2,
            child: Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 5),
                decoration: const BoxDecoration(
                    border: Border.fromBorderSide(BorderSide(width: 0.1))),
                child: Text(title)),
          ),
          Flexible(
            flex: 3,
            child: Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 5),
                decoration: const BoxDecoration(
                    border: Border.fromBorderSide(BorderSide(width: 0.1))),
                child: Text(value)),
          )
        ],
      ),
    );
  }
}

class HeaderTab extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;

  const HeaderTab({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      height: 40,
      decoration: const BoxDecoration(
          color: Color.fromARGB(255, 172, 207, 236),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          )),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Thông tin khách hàng",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          IconButton(
              onPressed: () => onPressed(),
              icon: const Icon(Icons.arrow_drop_down))
        ],
      ),
    );
  }
}
