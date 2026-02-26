class ContractsModel {
  bool? error;
  Data? data;
  String? message;

  ContractsModel({this.error, this.data, this.message});

  ContractsModel.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    data = json['data'] != null ?  Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['error'] = error;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = message;
    return data;
  }
}

class Data {
  int? totalItems;
  List<ContractData>? contracts;
  int? totalPages;
  int? currentPage;

  Data({this.totalItems, this.contracts, this.totalPages, this.currentPage});

  Data.fromJson(Map<String, dynamic> json) {
    totalItems = json['totalItems'];
    if (json['contracts'] != null) {
      contracts = <ContractData>[];
      json['contracts'].forEach((v) {
        contracts!.add( ContractData.fromJson(v));
      });
    }
    totalPages = json['totalPages'];
    currentPage = json['currentPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['totalItems'] = totalItems;
    if (contracts != null) {
      data['contracts'] = contracts!.map((v) => v.toJson()).toList();
    }
    data['totalPages'] = totalPages;
    data['currentPage'] = currentPage;
    return data;
  }
}

class ContractData {
  String? contractCode;
  String? contractPurposeValue;
  String? bookCode;
  String? customerName;
  String? customerAddress;
  String? customerStreet;
  String? customerTown;
  String? customerDistrict;
  String? customerPhone;
  String? updatedAt;
  String? contractType;
  String? contractUuid;
  String? createdAt;
  int? trackingNumber;
  String? contractTroubleReason;
  bool? contractIsTrouble;
  String? constructionStatus;
  String? constructionResponsiblePerson;
  ContractData(
      {this.contractCode,
      this.contractPurposeValue,
      this.bookCode,
      this.customerName,
      this.customerAddress,
      this.customerStreet,
      this.customerTown,
      this.customerDistrict,
      this.customerPhone,
      this.updatedAt,
      this.contractType,
      this.contractUuid,
      this.createdAt,
      this.trackingNumber,
      this.contractTroubleReason,
        this.contractIsTrouble,
        this.constructionStatus,
        this.constructionResponsiblePerson
      });

  ContractData.fromJson(Map<String, dynamic> json) {
    contractCode = json['contract_code'];
    contractPurposeValue = json['contract_purpose_value'];
    bookCode = json['book_code'];
    customerName = json['customer_name'];
    customerAddress = json['customer_address'];
    customerStreet = json['customer_street'];
    customerTown = json['customer_town'];
    customerDistrict = json['customer_district'];
    customerPhone = json['customer_phone'];
    updatedAt = json['updatedAt'];
    contractType = json['contract_type'];
    contractUuid = json['contract_uuid'];
    createdAt = json['createdAt'];
    trackingNumber = json['tracking_number'];
    contractTroubleReason = json['contract_trouble_reason'];
    contractIsTrouble = json['contract_is_trouble'];
    constructionStatus = json['construction_status'];
    constructionResponsiblePerson = json['construction_responsible_person'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['contract_code'] = contractCode;
    data['contract_purpose_value'] = contractPurposeValue;
    data['book_code'] = bookCode;
    data['customer_name'] = customerName;
    data['customer_address'] = customerAddress;
    data['customer_street'] = customerStreet;
    data['customer_town'] = customerTown;
    data['customer_district'] = customerDistrict;
    data['customer_phone'] = customerPhone;
    data['updatedAt'] = updatedAt;
    data['contract_type'] = contractType;
    data['contract_uuid'] = contractUuid;
    data['createdAt'] = createdAt;
    data['tracking_number'] = trackingNumber;
    data['contract_trouble_reason'] = contractTroubleReason;
    data['contract_is_trouble'] = contractIsTrouble;
    data['construction_status'] = constructionStatus;
    data['construction_responsible_person'] = constructionResponsiblePerson;
    return data;
  }
}
