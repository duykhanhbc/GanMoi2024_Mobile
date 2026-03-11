import 'package:dichvucapnuoc/controls/working_controller.dart';
import 'package:dichvucapnuoc/screen/working/working_screen.dart';
import 'package:dichvucapnuoc/shares/component/card_contract.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';

import '../../constants/constant.dart';
import '../../models/contract_model.dart';
import '../../services/contracts_service.dart';
import 'package:get/get.dart';

class ContractWorkingScreen extends StatefulWidget {
  final String title;

  const ContractWorkingScreen({super.key, required this.title});

  @override
  State<ContractWorkingScreen> createState() => _ContractWorkingScreenState();
}

class _ContractWorkingScreenState extends State<ContractWorkingScreen> {
  WorkingController workingCtl = Get.put(WorkingController());

  @override
  void initState() {
    workingCtl.getAllContractWorking();
    super.initState();
  }

  Future onGoBack(dynamic value) async {
    workingCtl.getAllContractWorking();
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
            // Here we take the value from the OrganizationOfConstructionScreen object that was created by
            // the App.build method, and use it to set our appbar title.
            title: Text(widget.title)),
        body: SafeArea(
          child:Obx(()=> workingCtl.isLoading.value == false? SingleChildScrollView(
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
                              child: Obx(()=> DropdownButton<String>(
                                  value: workingCtl.typeSearch.value,
                                  icon: const Icon(Icons.search),
                                  elevation: 10,
                                  style: const TextStyle(color: Colors.black),
                                  underline: Container(
                                    height: 2,
                                    color:
                                    const Color.fromARGB(255, 56, 53, 65),
                                  ),
                                  onChanged: (value) =>
                                      workingCtl.chooseTypeSearch(value!),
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
                              child: Obx(()=> workingCtl.typeSearch.value !="Địa chỉ"?Container(
                                margin: const EdgeInsets.all(5.0),
                                decoration: BoxDecoration(
                                    color: Colors.blue.shade100,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(width: 1)),
                                child: TextField(
                                  decoration: InputDecoration(
                                      border: InputBorder.none,
                                      hintText: "Search",
                                      contentPadding:
                                      EdgeInsets.symmetric(horizontal: 10)),
                                  onChanged: (value) =>
                                      workingCtl.searchContrach(value!),
                                ),
                              ):Container(
                                child: Row(
                                  children: [
                                    Flexible(
                                      flex: 2,
                                      child: Container(
                                          alignment: Alignment.centerLeft,
                                          padding: const EdgeInsets.only(left: 5),
                                          child:  Text("Số nhà:", style: TextStyle(
                                              fontSize: 15
                                          ),)),
                                    ),
                                    Flexible(
                                        flex: 5,
                                        child: Container(
                                            alignment: Alignment.centerLeft,
                                            child: TextField(
                                                obscureText: false,
                                                keyboardType:  TextInputType.text,
                                                onChanged: (value)=> workingCtl.searchContrachAddress(value,"Address")
                                            )
                                        ))
                                  ],
                                ),
                              ),
                              )
                          )
                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(bottom: 15),
                      child: Obx(()=>workingCtl.typeSearch.value !="Địa chỉ"?
                      Container():Container(
                        child: Row(
                          children: [
                            Flexible(
                              flex: 2,
                              child: Container(
                                  alignment: Alignment.centerLeft,
                                  padding: const EdgeInsets.only(left: 5),
                                  child:  Text("Địa chỉ:", style: TextStyle(
                                      fontSize: 15
                                  ),)),
                            ),
                            Flexible(
                                flex: 7,
                                child: Container(
                                    alignment: Alignment.centerLeft,
                                    child: TextField(
                                        obscureText: false,
                                        keyboardType:  TextInputType.text,
                                        onChanged: (value)=> workingCtl.searchContrachAddress(value,"Street")
                                    )
                                ))
                          ],
                        ),
                      )
                      ),
                    ),
                    Container(
                      height: size.height * 0.82,
                      child: Obx(
                            () => workingCtl.isLoading.value
                            ? const Center(
                          child: CircularProgressIndicator(),
                        )
                            : ListView.builder(
                            itemCount:
                            workingCtl?.listContract.value.length ?? 0,
                            itemBuilder: (context, index) {
                              final item =
                              workingCtl.listContract.value[index];
                              return CardContract(
                                index: index,
                                item: item,
                                isThiCong: true,
                                onPressed: () {
                                  workingCtl.getContractSelect(
                                      item, context);
                                },
                              );
                            }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ): Center(child: CircularProgressIndicator(), ),
        ),
        ),
    );
  }
}
