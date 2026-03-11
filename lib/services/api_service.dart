class ApiService{
  static  String baseUrl = "http://dvkh.giadinhwater.vn:6001/api/v1/";
  static  String baseUrlImage = "http://dvkh.giadinhwater.vn:6001/images";
  //static  String baseUrl = "http://192.168.2.106:6001/api/v1/";
  //static  String baseUrlImage = "http://192.168.2.106:6001/images";
 // static  String baseUrl = "http://192.168.1.3:6001/api/v1/";
  static ApiRoute apiRoute = ApiRoute();
}
class ApiRoute{
  final String apikey = "U2FsdGVkX1/zmxUCVkA9gTIgQzQLz7WCNxRyQlTJcwvAG4GXkNhk+s5p4wrRJmTe";
  final String login = "login";
  final String getContractSurvey = "search-contract?page_Id=2";
  final String getContractWorking = "search-contract?page_Id=9";
    final String getContractSuppervisor = "search-contract?page_Id=8";
  final String putSurvey ="contracts/khao-sat/";
   final String getContractFull ="contracts/";
  final String getProductFull ="products";
  final String getMaxBooCode ="giadinhwater/getMaxNumbDanhBa?svenchar=";
  final String getWorkpageContract ="work-page/";
  final String acceptSuppervisor="contracts/giam-sat-thi-cong/";
  final String acceptWorking="contracts/to-chuc-thi-cong/";
  final String sendFileGis="contracts/gis-attracted-document/";
  final String getListDMAByUser= "dma-by-user";
}