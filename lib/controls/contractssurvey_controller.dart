import 'package:dichvucapnuoc/models/contract_model.dart';
import 'package:dichvucapnuoc/services/contracts_service.dart';
import 'package:get/get.dart';


class ContractsSurveyController extends GetxController{
  var isloading = false.obs;
  ContractsModel? contractsModel ;
  @override
  void onInit() {
    
    super.onInit();
    isloading.value = true;
    ContractsService.getContractsSurvey().then((value) {
     
      //  contractsModel = value;
         isloading.value = false;
    }
  
    );
  }
}