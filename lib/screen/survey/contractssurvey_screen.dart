import 'package:dichvucapnuoc/controls/survey_controller.dart';
import 'package:dichvucapnuoc/shares/component/card_contract.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/constant.dart';

class ContractsSurveyScreen extends StatefulWidget {
  const ContractsSurveyScreen({required this.title, super.key});

  final String title;

  @override
  State<ContractsSurveyScreen> createState() => _ContractsSurveyScreenState();
}

class _ContractsSurveyScreenState extends State<ContractsSurveyScreen> {
  SurveyController surveyCtl = Get.put(SurveyController());

  @override
  void initState() {
    surveyCtl.getAllContractSurvey();
    super.initState();
  }

  Future onGoBack(dynamic value) async {
    surveyCtl.getAllContractSurvey();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
          leading: BackButton(
              onPressed: () {
                Navigator.pop(context);
              },
              color: Colors.black),
          title: Text(widget.title)),
      body: SafeArea(
          child: Obx(
        () => surveyCtl.isLoading ==false? SingleChildScrollView(
          child: Center(
            child: Container(
              alignment: Alignment.bottomCenter,
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: size.height * 0.075,
                    width: size.width,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 120,
                          child: Obx(() => DropdownButton<String>(
                              value: surveyCtl.typeSearch.value,
                              icon: const Icon(Icons.search),
                              elevation: 10,
                              style: const TextStyle(color: Colors.black),
                              underline: Container(
                                height: 2,
                                color: const Color.fromARGB(255, 56, 53, 65),
                              ),
                              onChanged: (value) =>
                                  surveyCtl.chooseTypeSearch(value!),
                              items: Constant.listSearch
                                  .map<DropdownMenuItem<String>>(
                                      (String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList())),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Expanded(
                            child: Obx(
                          () => surveyCtl.typeSearch.value != "Địa chỉ"
                              ? Container(
                                  margin: const EdgeInsets.all(5.0),
                                  decoration: BoxDecoration(
                                      color: Colors.blue.shade100,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(width: 1)),
                                  child: TextField(
                                    decoration: InputDecoration(
                                        border: InputBorder.none,
                                        hintText: "Search",
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 10)),
                                    onChanged: (value) =>
                                        surveyCtl.searchContrach(value!),
                                  ),
                                )
                              : Container(
                                  child: Row(
                                    children: [
                                      Flexible(
                                        flex: 2,
                                        child: Container(
                                            alignment: Alignment.centerLeft,
                                            padding:
                                                const EdgeInsets.only(left: 5),
                                            child: Text(
                                              "Số nhà:",
                                              style: TextStyle(fontSize: 15),
                                            )),
                                      ),
                                      Flexible(
                                          flex: 5,
                                          child: Container(
                                              alignment: Alignment.centerLeft,
                                              child: TextField(
                                                  obscureText: false,
                                                  keyboardType:
                                                      TextInputType.text,
                                                  onChanged: (value) => surveyCtl
                                                      .searchContrachAddress(
                                                          value, "Address"))))
                                    ],
                                  ),
                                ),
                        ))
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(bottom: 15),
                    child: Obx(() => surveyCtl.typeSearch.value != "Địa chỉ"
                        ? Container()
                        : Container(
                            child: Row(
                              children: [
                                Flexible(
                                  flex: 2,
                                  child: Container(
                                      alignment: Alignment.centerLeft,
                                      padding: const EdgeInsets.only(left: 5),
                                      child: Text(
                                        "Địa chỉ:",
                                        style: TextStyle(fontSize: 15),
                                      )),
                                ),
                                Flexible(
                                    flex: 7,
                                    child: Container(
                                        alignment: Alignment.centerLeft,
                                        child: TextField(
                                            obscureText: false,
                                            keyboardType: TextInputType.text,
                                            onChanged: (value) =>
                                                surveyCtl.searchContrachAddress(
                                                    value, "Street"))))
                              ],
                            ),
                          )),
                  ),
                  Container(
                    height: size.height * 0.82,
                    child: Obx(
                      () => surveyCtl.isLoading.value
                          ? const Center(
                              child: CircularProgressIndicator(),
                            )
                          : ListView.builder(
                              itemCount:
                                  surveyCtl?.listContract.value.length ?? 0,
                              itemBuilder: (context, index) {
                                final item =
                                    surveyCtl.listContract.value[index];
                                return CardContract(
                                  index: index,
                                  item: item,
                                  onPressed: () {
                                    surveyCtl.getContractSelect(item, context);
                                  },
                                );
                              }),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ): Center(child: CircularProgressIndicator()),
      )),
    );
  }
}
