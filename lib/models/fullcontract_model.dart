import 'dart:ffi';

class FullContractModel {
  bool? error;
  FullContractData? data;
  String? message;

  FullContractModel({this.error, this.data, this.message});

  FullContractModel.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    data = json['data'] != null ?  FullContractData.fromJson(json['data']) : null;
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

class FullContractData {
  String? contractUuid;
  String? index;
  String? contractType;
  String? pipeSizeValue;
  String? customerType;
  String? contractCode;
  String? bookCode;
  String? documentCode;
  String? dmaCode;
  String? locationClock;
  String? customerName;
  String? customerAddress;
  String? customerStreet;
  String? customerDistrict;
  String? customerTown;
  String? customerPhone;
  String? contractPurposeValue;
  String? nameOnContract;
  String? mountingAddress;
  String? mountingStreet;
  String? mountingDistrict;
  String? mountingTown;
  String? defaultPipeValue;
  String? pipeTypeValue;
  String? streetFrontageValue;
  String? streetTextureValue;
  String? streetTextureDiggingValue;
  String? billAddress;
  String? billDistrict;
  String? billTown;
  String? billStreet;
  String? contractNote;
  String? contractFeeValue;
  String? contractCreatedBy;
  String? materialInformation;
  bool? contractIsTrouble;
  String? pageCirculationQuota;
  String? pageCirculationPriceList;
  String? pageSurveyConfirmPerson;
  String? pageSurveyConfirmPersonDepartment;
  String? pageSurveyConfirmDate;
  String? pageSurveyNote;
  bool? noNeedPermission;
  String? pageTechnicalConfirmPerson;
  String? pageTechnicalConfirmPersonDepartment;
  String? pageTechnicalConfirmDate;
  String? pageTechnicalNote;
  String? pageTechnicalNote2;
  String? pagePermissionNote;
  String? pagePermissionConfirmPerson;
  String? pagePermissionConfirmPersonDepartment;
  String? pagePermissionConfirmDate;
  String? pageSupervisionConfirmPerson;
  String? pageSupervisionConfirmPersonDepartment;
  String? pageSupervisionConfirmDate;
  String? pageSupervisionNote;
  String? pageOrganizationConfirmPerson;
  String? pageOrganizationConfirmPersonDepartment;
  String? pageOrganizationConfirmDate;
  String? pageOrganizationNote;
  String? pageGisConfirmPerson;
  String? pageGisConfirmPersonDepartment;
  String? pageGisConfirmDate;
  String? pageGisNote;
  int? trackingNumber;
  String? trackingNumberSuccessList;
  String? attactedFileList;
  String? licenseTerm;
  String? constructionTime;
  String? pageAssignedTroubleDept;
  String? constructionPerformPerson;
  String? constructionResponsiblePerson;
  String? constructionPerformAssignmentNote;
  String? constructionResponsibleAssignmentNote;
  String? constructionPerformPersonName;
  String? constructionResponsiblePersonName;
  bool? inConstructionSupervisorProccess;
  String? constructionStatus;
  String? nghiemthuDaoDuong;
  String? nghiemthuTaiLap;
  String? nghiemthuLapDat;
  String? nghiemthuCatMatDuong;
  String? createdAt;
  String? updatedAt;
  List<AttractedFiles>? attractedFiles;
  List<DebtFiles>? debtFiles;
  List<SurveyFiles>? surveyFiles;
  List<PermissionFiles>? permissionFiles;
  List<ExecutiveFiles>? executiveFiles;
  List<SupervisorFiles>? supervisorFiles;
  List<GisFiles>? gisFiles;
  List<ReceiptPermissionFiles>? receiptPermissionFiles;
  List<EstimateCostFiles>? estimateCostFiles;
  List<CompletionFiles>? completionFiles;
  List<GisPreviewFiles>? gisPreviewFiles;
  List<TroubleFiles>? troubleFiles;
  PermissionDigFiles? permissionDigFiles;
  List<ExpensesFiles>? expensesFiles;
  List<ListLogTrouble>? listLogTrouble;

  FullContractData(
      {this.contractUuid,
        this.index,
        this.contractType,
        this.pipeSizeValue,
        this.customerType,
        this.contractCode,
        this.bookCode,
        this.documentCode,
        this.dmaCode,
        this.locationClock,
        this.customerName,
        this.customerAddress,
        this.customerStreet,
        this.customerDistrict,
        this.customerTown,
        this.customerPhone,
        this.contractPurposeValue,
        this.nameOnContract,
        this.mountingAddress,
        this.mountingStreet,
        this.mountingDistrict,
        this.mountingTown,
        this.defaultPipeValue,
        this.pipeTypeValue,
        this.streetFrontageValue,
        this.streetTextureValue,
        this.streetTextureDiggingValue,
        this.billAddress,
        this.billDistrict,
        this.billTown,
        this.billStreet,
        this.contractNote,
        this.contractFeeValue,
        this.contractCreatedBy,
        this.materialInformation,
        this.contractIsTrouble,
        this.pageCirculationQuota,
        this.pageCirculationPriceList,
        this.pageSurveyConfirmPerson,
        this.pageSurveyConfirmPersonDepartment,
        this.pageSurveyConfirmDate,
        this.pageSurveyNote,
        this.noNeedPermission,
        this.pageTechnicalConfirmPerson,
        this.pageTechnicalConfirmPersonDepartment,
        this.pageTechnicalConfirmDate,
        this.pageTechnicalNote,
        this.pageTechnicalNote2,
        this.pagePermissionNote,
        this.pagePermissionConfirmPerson,
        this.pagePermissionConfirmPersonDepartment,
        this.pagePermissionConfirmDate,
        this.pageSupervisionConfirmPerson,
        this.pageSupervisionConfirmPersonDepartment,
        this.pageSupervisionConfirmDate,
        this.pageSupervisionNote,
        this.pageOrganizationConfirmPerson,
        this.pageOrganizationConfirmPersonDepartment,
        this.pageOrganizationConfirmDate,
        this.pageOrganizationNote,
        this.pageGisConfirmPerson,
        this.pageGisConfirmPersonDepartment,
        this.pageGisConfirmDate,
        this.pageGisNote,
        this.trackingNumber,
        this.trackingNumberSuccessList,
        this.attactedFileList,
        this.licenseTerm,
        this.constructionTime,
        this.pageAssignedTroubleDept,
        this.constructionPerformPerson,
        this.constructionResponsiblePerson,
        this.constructionPerformAssignmentNote,
        this.constructionResponsibleAssignmentNote,
        this.constructionPerformPersonName,
        this.constructionResponsiblePersonName,
        this.inConstructionSupervisorProccess,
        this.constructionStatus,
        this.nghiemthuDaoDuong,
        this.nghiemthuTaiLap,
        this.nghiemthuLapDat,
        this.nghiemthuCatMatDuong,
        this.createdAt,
        this.updatedAt,
        this.attractedFiles,
        this.debtFiles,
        this.surveyFiles,
        this.permissionFiles,
        this.executiveFiles,
        this.supervisorFiles,
        this.gisFiles,
        this.receiptPermissionFiles,
        this.estimateCostFiles,
        this.completionFiles,
        this.gisPreviewFiles,
        this.troubleFiles,
        this.permissionDigFiles,
        this.expensesFiles,
        this.listLogTrouble});

  FullContractData.fromJson(Map<String, dynamic> json) {
    contractUuid = json['contract_uuid'];
    index = json['index'];
    contractType = json['contract_type'];
    pipeSizeValue = json['pipe_size_value'];
    customerType = json['customer_type'];
    contractCode = json['contract_code'];
    bookCode = json['book_code'];
    documentCode = json['document_code'];
    dmaCode = json['dma_code'];
    locationClock = json['location_clock'];
    customerName = json['customer_name'];
    customerAddress = json['customer_address'];
    customerStreet = json['customer_street'];
    customerDistrict = json['customer_district'];
    customerTown = json['customer_town'];
    customerPhone = json['customer_phone'];
    contractPurposeValue = json['contract_purpose_value'];
    nameOnContract = json['name_on_contract'];
    mountingAddress = json['mounting_address'];
    mountingStreet = json['mounting_street'];
    mountingDistrict = json['mounting_district'];
    mountingTown = json['mounting_town'];
    defaultPipeValue = json['default_pipe_value'];
    pipeTypeValue = json['pipe_type_value'];
    streetFrontageValue = json['street_frontage_value'];
    streetTextureValue = json['street_texture_value'];
    streetTextureDiggingValue = json['street_texture_digging_value'];
    billAddress = json['bill_address'];
    billDistrict = json['bill_district'];
    billTown = json['bill_town'];
    billStreet = json['bill_street'];
    contractNote = json['contract_note'];
    contractFeeValue = json['contract_fee_value'];
    contractCreatedBy = json['contract_created_by'];
    materialInformation = json['material_information'];
    contractIsTrouble = json['contract_is_trouble'];
    pageCirculationQuota = json['page_circulation_quota'];
    pageCirculationPriceList = json['page_circulation_price_list'];
    pageSurveyConfirmPerson = json['page_survey_confirm_person'];
    pageSurveyConfirmPersonDepartment =
    json['page_survey_confirm_person_department'];
    pageSurveyConfirmDate = json['page_survey_confirm_date'];
    pageSurveyNote = json['page_survey_note'];
    noNeedPermission = json['no_need_permission'];
    pageTechnicalConfirmPerson = json['page_technical_confirm_person'];
    pageTechnicalConfirmPersonDepartment =
    json['page_technical_confirm_person_department'];
    pageTechnicalConfirmDate = json['page_technical_confirm_date'];
    pageTechnicalNote = json['page_technical_note'];
    pageTechnicalNote2 = json['page_technical_note_2'];
    pagePermissionNote = json['page_permission_note'];
    pagePermissionConfirmPerson = json['page_permission_confirm_person'];
    pagePermissionConfirmPersonDepartment =
    json['page_permission_confirm_person_department'];
    pagePermissionConfirmDate = json['page_permission_confirm_date'];
    pageSupervisionConfirmPerson = json['page_supervision_confirm_person'];
    pageSupervisionConfirmPersonDepartment =
    json['page_supervision_confirm_person_department'];
    pageSupervisionConfirmDate = json['page_supervision_confirm_date'];
    pageSupervisionNote = json['page_supervision_note'];
    pageOrganizationConfirmPerson = json['page_organization_confirm_person'];
    pageOrganizationConfirmPersonDepartment =
    json['page_organization_confirm_person_department'];
    pageOrganizationConfirmDate = json['page_organization_confirm_date'];
    pageOrganizationNote = json['page_organization_note'];
    pageGisConfirmPerson = json['page_gis_confirm_person'];
    pageGisConfirmPersonDepartment = json['page_gis_confirm_person_department'];
    pageGisConfirmDate = json['page_gis_confirm_date'];
    pageGisNote = json['page_gis_note'];
    trackingNumber = json['tracking_number'];
    trackingNumberSuccessList = json['tracking_number_success_list'];
    attactedFileList = json['attacted_file_list'];
    licenseTerm = json['license_term'];
    constructionTime = json['construction_time'];
    pageAssignedTroubleDept = json['page_assigned_trouble_dept'];
    constructionPerformPerson = json['construction_perform_person'];
    constructionResponsiblePerson = json['construction_responsible_person'];
    constructionPerformAssignmentNote =
    json['construction_perform_assignment_note'];
    constructionResponsibleAssignmentNote =
    json['construction_responsible_assignment_note'];
    constructionPerformPersonName = json['construction_perform_person_name'];
    constructionResponsiblePersonName =
    json['construction_responsible_person_name'];
    inConstructionSupervisorProccess =
    json['in_construction_supervisor_proccess'];
    constructionStatus = json['construction_status'];
    nghiemthuDaoDuong = json['nghiemthu_dao_duong'];
    nghiemthuTaiLap = json['nghiemthu_tai_lap'];
    nghiemthuLapDat = json['nghiemthu_lap_dat'];
    nghiemthuCatMatDuong = json['nghiemthu_cat_mat_duong'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['attracted_files'] != null) {
      attractedFiles = <AttractedFiles>[];
      json['attracted_files'].forEach((v) {
        attractedFiles!.add(new AttractedFiles.fromJson(v));
      });
    }
    if (json['debt_files'] != null) {
      debtFiles = <DebtFiles>[];
      json['debt_files'].forEach((v) {
        debtFiles!.add(new DebtFiles.fromJson(v));
      });
    }
    if (json['survey_files'] != null) {
      surveyFiles = <SurveyFiles>[];
      json['survey_files'].forEach((v) {
        surveyFiles!.add(new SurveyFiles.fromJson(v));
      });
    }
    if (json['permission_files'] != null) {
      permissionFiles = <PermissionFiles>[];
      json['permission_files'].forEach((v) {
        permissionFiles!.add(new PermissionFiles.fromJson(v));
      });
    }
    if (json['executive_files'] != null) {
      executiveFiles = <ExecutiveFiles>[];
      json['executive_files'].forEach((v) {
        executiveFiles!.add(new ExecutiveFiles.fromJson(v));
      });
    }
    if (json['supervisor_files'] != null) {
      supervisorFiles = <SupervisorFiles>[];
      json['supervisor_files'].forEach((v) {
        supervisorFiles!.add(new SupervisorFiles.fromJson(v));
      });
    }
    if (json['gis_files'] != null) {
      gisFiles = <GisFiles>[];
      json['gis_files'].forEach((v) {
        gisFiles!.add(new GisFiles.fromJson(v));
      });
    }
    if (json['receipt_permission_files'] != null) {
      receiptPermissionFiles = <ReceiptPermissionFiles>[];
      json['receipt_permission_files'].forEach((v) {
        receiptPermissionFiles!.add(new ReceiptPermissionFiles.fromJson(v));
      });
    }
    if (json['estimate_cost_files'] != null) {
      estimateCostFiles = <EstimateCostFiles>[];
      json['estimate_cost_files'].forEach((v) {
        estimateCostFiles!.add(new EstimateCostFiles.fromJson(v));
      });
    }
    if (json['completion_files'] != null) {
      completionFiles = <CompletionFiles>[];
      json['completion_files'].forEach((v) {
        completionFiles!.add(new CompletionFiles.fromJson(v));
      });
    }
    if (json['gis_preview_files'] != null) {
      gisPreviewFiles = <GisPreviewFiles>[];
      json['gis_preview_files'].forEach((v) {
        gisPreviewFiles!.add(new GisPreviewFiles.fromJson(v));
      });
    }
    if (json['trouble_files'] != null) {
      troubleFiles = <TroubleFiles>[];
      json['trouble_files'].forEach((v) {
        troubleFiles!.add(new TroubleFiles.fromJson(v));
      });
    }
    permissionDigFiles = json['permission_dig_files'] != null
        ? new PermissionDigFiles.fromJson(json['permission_dig_files'])
        : null;
    if (json['expenses_files'] != null) {
      expensesFiles = <ExpensesFiles>[];
      json['expenses_files'].forEach((v) {
        expensesFiles!.add(new ExpensesFiles.fromJson(v));
      });
    }
    if (json['list_log_trouble'] != null) {
      listLogTrouble = <ListLogTrouble>[];
      json['list_log_trouble'].forEach((v) {
        listLogTrouble!.add(new ListLogTrouble.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['contract_uuid'] = this.contractUuid;
    data['index'] = this.index;
    data['contract_type'] = this.contractType;
    data['pipe_size_value'] = this.pipeSizeValue;
    data['customer_type'] = this.customerType;
    data['contract_code'] = this.contractCode;
    data['book_code'] = this.bookCode;
    data['document_code'] = this.documentCode;
    data['dma_code'] = this.dmaCode;
    data['location_clock'] = this.locationClock;
    data['customer_name'] = this.customerName;
    data['customer_address'] = this.customerAddress;
    data['customer_street'] = this.customerStreet;
    data['customer_district'] = this.customerDistrict;
    data['customer_town'] = this.customerTown;
    data['customer_phone'] = this.customerPhone;
    data['contract_purpose_value'] = this.contractPurposeValue;
    data['name_on_contract'] = this.nameOnContract;
    data['mounting_address'] = this.mountingAddress;
    data['mounting_street'] = this.mountingStreet;
    data['mounting_district'] = this.mountingDistrict;
    data['mounting_town'] = this.mountingTown;
    data['default_pipe_value'] = this.defaultPipeValue;
    data['pipe_type_value'] = this.pipeTypeValue;
    data['street_frontage_value'] = this.streetFrontageValue;
    data['street_texture_value'] = this.streetTextureValue;
    data['street_texture_digging_value'] = this.streetTextureDiggingValue;
    data['bill_address'] = this.billAddress;
    data['bill_district'] = this.billDistrict;
    data['bill_town'] = this.billTown;
    data['bill_street'] = this.billStreet;
    data['contract_note'] = this.contractNote;
    data['contract_fee_value'] = this.contractFeeValue;
    data['contract_created_by'] = this.contractCreatedBy;
    data['material_information'] = this.materialInformation;
    data['contract_is_trouble'] = this.contractIsTrouble;
    data['page_circulation_quota'] = this.pageCirculationQuota;
    data['page_circulation_price_list'] = this.pageCirculationPriceList;
    data['page_survey_confirm_person'] = this.pageSurveyConfirmPerson;
    data['page_survey_confirm_person_department'] =
        this.pageSurveyConfirmPersonDepartment;
    data['page_survey_confirm_date'] = this.pageSurveyConfirmDate;
    data['page_survey_note'] = this.pageSurveyNote;
    data['no_need_permission'] = this.noNeedPermission;
    data['page_technical_confirm_person'] = this.pageTechnicalConfirmPerson;
    data['page_technical_confirm_person_department'] =
        this.pageTechnicalConfirmPersonDepartment;
    data['page_technical_confirm_date'] = this.pageTechnicalConfirmDate;
    data['page_technical_note'] = this.pageTechnicalNote;
    data['page_technical_note_2'] = this.pageTechnicalNote2;
    data['page_permission_note'] = this.pagePermissionNote;
    data['page_permission_confirm_person'] = this.pagePermissionConfirmPerson;
    data['page_permission_confirm_person_department'] =
        this.pagePermissionConfirmPersonDepartment;
    data['page_permission_confirm_date'] = this.pagePermissionConfirmDate;
    data['page_supervision_confirm_person'] = this.pageSupervisionConfirmPerson;
    data['page_supervision_confirm_person_department'] =
        this.pageSupervisionConfirmPersonDepartment;
    data['page_supervision_confirm_date'] = this.pageSupervisionConfirmDate;
    data['page_supervision_note'] = this.pageSupervisionNote;
    data['page_organization_confirm_person'] =
        this.pageOrganizationConfirmPerson;
    data['page_organization_confirm_person_department'] =
        this.pageOrganizationConfirmPersonDepartment;
    data['page_organization_confirm_date'] = this.pageOrganizationConfirmDate;
    data['page_organization_note'] = this.pageOrganizationNote;
    data['page_gis_confirm_person'] = this.pageGisConfirmPerson;
    data['page_gis_confirm_person_department'] =
        this.pageGisConfirmPersonDepartment;
    data['page_gis_confirm_date'] = this.pageGisConfirmDate;
    data['page_gis_note'] = this.pageGisNote;
    data['tracking_number'] = this.trackingNumber;
    data['tracking_number_success_list'] = this.trackingNumberSuccessList;
    data['attacted_file_list'] = this.attactedFileList;
    data['license_term'] = this.licenseTerm;
    data['construction_time'] = this.constructionTime;
    data['page_assigned_trouble_dept'] = this.pageAssignedTroubleDept;
    data['construction_perform_person'] = this.constructionPerformPerson;
    data['construction_responsible_person'] =
        this.constructionResponsiblePerson;
    data['construction_perform_assignment_note'] =
        this.constructionPerformAssignmentNote;
    data['construction_responsible_assignment_note'] =
        this.constructionResponsibleAssignmentNote;
    data['construction_perform_person_name'] =
        this.constructionPerformPersonName;
    data['construction_responsible_person_name'] =
        this.constructionResponsiblePersonName;
    data['in_construction_supervisor_proccess'] =
        this.inConstructionSupervisorProccess;
    data['construction_status'] = this.constructionStatus;
    data['nghiemthu_dao_duong'] = this.nghiemthuDaoDuong;
    data['nghiemthu_tai_lap'] = this.nghiemthuTaiLap;
    data['nghiemthu_lap_dat'] = this.nghiemthuLapDat;
    data['nghiemthu_cat_mat_duong'] = this.nghiemthuCatMatDuong;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.attractedFiles != null) {
      data['attracted_files'] =
          this.attractedFiles!.map((v) => v.toJson()).toList();
    }
    if (this.debtFiles != null) {
      data['debt_files'] = this.debtFiles!.map((v) => v.toJson()).toList();
    }
    if (this.surveyFiles != null) {
      data['survey_files'] = this.surveyFiles!.map((v) => v.toJson()).toList();
    }
    if (this.permissionFiles != null) {
      data['permission_files'] =
          this.permissionFiles!.map((v) => v.toJson()).toList();
    }
    if (this.executiveFiles != null) {
      data['executive_files'] =
          this.executiveFiles!.map((v) => v.toJson()).toList();
    }
    if (this.supervisorFiles != null) {
      data['supervisor_files'] =
          this.supervisorFiles!.map((v) => v.toJson()).toList();
    }
    if (this.gisFiles != null) {
      data['gis_files'] = this.gisFiles!.map((v) => v.toJson()).toList();
    }
    if (this.receiptPermissionFiles != null) {
      data['receipt_permission_files'] =
          this.receiptPermissionFiles!.map((v) => v.toJson()).toList();
    }
    if (this.estimateCostFiles != null) {
      data['estimate_cost_files'] =
          this.estimateCostFiles!.map((v) => v.toJson()).toList();
    }
    if (this.completionFiles != null) {
      data['completion_files'] =
          this.completionFiles!.map((v) => v.toJson()).toList();
    }
    if (this.gisPreviewFiles != null) {
      data['gis_preview_files'] =
          this.gisPreviewFiles!.map((v) => v.toJson()).toList();
    }
    if (this.troubleFiles != null) {
      data['trouble_files'] =
          this.troubleFiles!.map((v) => v.toJson()).toList();
    }
    if (this.permissionDigFiles != null) {
      data['permission_dig_files'] = this.permissionDigFiles!.toJson();
    }
    if (this.expensesFiles != null) {
      data['expenses_files'] =
          this.expensesFiles!.map((v) => v.toJson()).toList();
    }
    if (this.listLogTrouble != null) {
      data['list_log_trouble'] =
          this.listLogTrouble!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AttractedFiles {
  String? attractedDocumentUuid;
  String? contractUuid;
  String? attractedDocumentUrl;
  String? attractedDocumentName;
  String? attractedDocumentType;
  String? createdAt;
  String? updatedAt;

  AttractedFiles(
      {this.attractedDocumentUuid,
        this.contractUuid,
        this.attractedDocumentUrl,
        this.attractedDocumentName,
        this.attractedDocumentType,
        this.createdAt,
        this.updatedAt});

  AttractedFiles.fromJson(Map<String, dynamic> json) {
    attractedDocumentUuid = json['attracted_document_uuid'];
    contractUuid = json['contract_uuid'];
    attractedDocumentUrl = json['attracted_document_url'];
    attractedDocumentName = json['attracted_document_name'];
    attractedDocumentType = json['attracted_document_type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attracted_document_uuid'] = this.attractedDocumentUuid;
    data['contract_uuid'] = this.contractUuid;
    data['attracted_document_url'] = this.attractedDocumentUrl;
    data['attracted_document_name'] = this.attractedDocumentName;
    data['attracted_document_type'] = this.attractedDocumentType;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class DebtFiles {
  String? debtDocumentUuid;
  String? contractUuid;
  String? debtDocumentUrl;
  String? debtDocumentName;
  String? debtDocumentType;
  String? createdAt;
  String? updatedAt;

  DebtFiles(
      {this.debtDocumentUuid,
        this.contractUuid,
        this.debtDocumentUrl,
        this.debtDocumentName,
        this.debtDocumentType,
        this.createdAt,
        this.updatedAt});

  DebtFiles.fromJson(Map<String, dynamic> json) {
    debtDocumentUuid = json['debt_document_uuid'];
    contractUuid = json['contract_uuid'];
    debtDocumentUrl = json['debt_document_url'];
    debtDocumentName = json['debt_document_name'];
    debtDocumentType = json['debt_document_type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['debt_document_uuid'] = this.debtDocumentUuid;
    data['contract_uuid'] = this.contractUuid;
    data['debt_document_url'] = this.debtDocumentUrl;
    data['debt_document_name'] = this.debtDocumentName;
    data['debt_document_type'] = this.debtDocumentType;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class SurveyFiles {
  String? surveyDocumentUuid;
  String? contractUuid;
  String? surveyDocumentUrl;
  String? surveyDocumentName;
  String? surveyDocumentType;
  String? createdAt;
  String? updatedAt;

  SurveyFiles(
      {this.surveyDocumentUuid,
        this.contractUuid,
        this.surveyDocumentUrl,
        this.surveyDocumentName,
        this.surveyDocumentType,
        this.createdAt,
        this.updatedAt});

  SurveyFiles.fromJson(Map<String, dynamic> json) {
    surveyDocumentUuid = json['survey_document_uuid'];
    contractUuid = json['contract_uuid'];
    surveyDocumentUrl = json['survey_document_url'];
    surveyDocumentName = json['survey_document_name'];
    surveyDocumentType = json['survey_document_type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['survey_document_uuid'] = this.surveyDocumentUuid;
    data['contract_uuid'] = this.contractUuid;
    data['survey_document_url'] = this.surveyDocumentUrl;
    data['survey_document_name'] = this.surveyDocumentName;
    data['survey_document_type'] = this.surveyDocumentType;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class PermissionFiles {
  String? permissionDocumentUuid;
  String? contractUuid;
  String? permissionDocumentUrl;
  String? permissionDocumentName;
  String? permissionDocumentType;
  String? createdAt;
  String? updatedAt;

  PermissionFiles(
      {this.permissionDocumentUuid,
        this.contractUuid,
        this.permissionDocumentUrl,
        this.permissionDocumentName,
        this.permissionDocumentType,
        this.createdAt,
        this.updatedAt});

  PermissionFiles.fromJson(Map<String, dynamic> json) {
    permissionDocumentUuid = json['permission_document_uuid'];
    contractUuid = json['contract_uuid'];
    permissionDocumentUrl = json['permission_document_url'];
    permissionDocumentName = json['permission_document_name'];
    permissionDocumentType = json['permission_document_type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['permission_document_uuid'] = this.permissionDocumentUuid;
    data['contract_uuid'] = this.contractUuid;
    data['permission_document_url'] = this.permissionDocumentUrl;
    data['permission_document_name'] = this.permissionDocumentName;
    data['permission_document_type'] = this.permissionDocumentType;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class ExecutiveFiles {
  String? executiveDocumentUuid;
  String? contractUuid;
  String? executiveDocumentUrl;
  String? executiveDocumentName;
  String? executiveDocumentType;
  String? constructionPhase;
  String? createdAt;
  String? updatedAt;

  ExecutiveFiles(
      {this.executiveDocumentUuid,
        this.contractUuid,
        this.executiveDocumentUrl,
        this.executiveDocumentName,
        this.executiveDocumentType,
        this.constructionPhase,
        this.createdAt,
        this.updatedAt});

  ExecutiveFiles.fromJson(Map<String, dynamic> json) {
    executiveDocumentUuid = json['executive_document_uuid'];
    contractUuid = json['contract_uuid'];
    executiveDocumentUrl = json['executive_document_url'];
    executiveDocumentName = json['executive_document_name'];
    executiveDocumentType = json['executive_document_type'];
    constructionPhase = json['construction_phase'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['executive_document_uuid'] = this.executiveDocumentUuid;
    data['contract_uuid'] = this.contractUuid;
    data['executive_document_url'] = this.executiveDocumentUrl;
    data['executive_document_name'] = this.executiveDocumentName;
    data['executive_document_type'] = this.executiveDocumentType;
    data['construction_phase'] = this.constructionPhase;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class SupervisorFiles {
  String? supervisorDocumentUuid;
  String? contractUuid;
  String? supervisorDocumentUrl;
  String? supervisorDocumentName;
  String? supervisorDocumentType;
  String? createdAt;
  String? updatedAt;

  SupervisorFiles(
      {this.supervisorDocumentUuid,
        this.contractUuid,
        this.supervisorDocumentUrl,
        this.supervisorDocumentName,
        this.supervisorDocumentType,
        this.createdAt,
        this.updatedAt});

  SupervisorFiles.fromJson(Map<String, dynamic> json) {
    supervisorDocumentUuid = json['supervisor_document_uuid'];
    contractUuid = json['contract_uuid'];
    supervisorDocumentUrl = json['supervisor_document_url'];
    supervisorDocumentName = json['supervisor_document_name'];
    supervisorDocumentType = json['supervisor_document_type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['supervisor_document_uuid'] = this.supervisorDocumentUuid;
    data['contract_uuid'] = this.contractUuid;
    data['supervisor_document_url'] = this.supervisorDocumentUrl;
    data['supervisor_document_name'] = this.supervisorDocumentName;
    data['supervisor_document_type'] = this.supervisorDocumentType;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class GisFiles {
  String? gisDocumentUuid;
  String? contractUuid;
  String? gisDocumentUrl;
  String? gisDocumentName;
  String? gisDocumentType;
  String? createdAt;
  String? updatedAt;

  GisFiles(
      {this.gisDocumentUuid,
        this.contractUuid,
        this.gisDocumentUrl,
        this.gisDocumentName,
        this.gisDocumentType,
        this.createdAt,
        this.updatedAt});

  GisFiles.fromJson(Map<String, dynamic> json) {
    gisDocumentUuid = json['gis_document_uuid'];
    contractUuid = json['contract_uuid'];
    gisDocumentUrl = json['gis_document_url'];
    gisDocumentName = json['gis_document_name'];
    gisDocumentType = json['gis_document_type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['gis_document_uuid'] = this.gisDocumentUuid;
    data['contract_uuid'] = this.contractUuid;
    data['gis_document_url'] = this.gisDocumentUrl;
    data['gis_document_name'] = this.gisDocumentName;
    data['gis_document_type'] = this.gisDocumentType;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class ReceiptPermissionFiles {
  String? receiptPermissionDocumentUuid;
  String? contractUuid;
  String? receiptPermissionDocumentUrl;
  String? receiptPermissionDocumentName;
  String? receiptPermissionDocumentType;
  String? createdAt;
  String? updatedAt;

  ReceiptPermissionFiles(
      {this.receiptPermissionDocumentUuid,
        this.contractUuid,
        this.receiptPermissionDocumentUrl,
        this.receiptPermissionDocumentName,
        this.receiptPermissionDocumentType,
        this.createdAt,
        this.updatedAt});

  ReceiptPermissionFiles.fromJson(Map<String, dynamic> json) {
    receiptPermissionDocumentUuid = json['receipt_permission_document_uuid'];
    contractUuid = json['contract_uuid'];
    receiptPermissionDocumentUrl = json['receipt_permission_document_url'];
    receiptPermissionDocumentName = json['receipt_permission_document_name'];
    receiptPermissionDocumentType = json['receipt_permission_document_type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['receipt_permission_document_uuid'] =
        this.receiptPermissionDocumentUuid;
    data['contract_uuid'] = this.contractUuid;
    data['receipt_permission_document_url'] = this.receiptPermissionDocumentUrl;
    data['receipt_permission_document_name'] =
        this.receiptPermissionDocumentName;
    data['receipt_permission_document_type'] =
        this.receiptPermissionDocumentType;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class EstimateCostFiles {
  String? estimateCostDocumentUuid;
  String? contractUuid;
  String? estimateCostDocumentUrl;
  String? estimateCostDocumentName;
  String? estimateCostDocumentType;
  String? createdAt;
  String? updatedAt;

  EstimateCostFiles(
      {this.estimateCostDocumentUuid,
        this.contractUuid,
        this.estimateCostDocumentUrl,
        this.estimateCostDocumentName,
        this.estimateCostDocumentType,
        this.createdAt,
        this.updatedAt});

  EstimateCostFiles.fromJson(Map<String, dynamic> json) {
    estimateCostDocumentUuid = json['estimate_cost_document_uuid'];
    contractUuid = json['contract_uuid'];
    estimateCostDocumentUrl = json['estimate_cost_document_url'];
    estimateCostDocumentName = json['estimate_cost_document_name'];
    estimateCostDocumentType = json['estimate_cost_document_type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['estimate_cost_document_uuid'] = this.estimateCostDocumentUuid;
    data['contract_uuid'] = this.contractUuid;
    data['estimate_cost_document_url'] = this.estimateCostDocumentUrl;
    data['estimate_cost_document_name'] = this.estimateCostDocumentName;
    data['estimate_cost_document_type'] = this.estimateCostDocumentType;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class CompletionFiles {
  String? completionDocumentUuid;
  String? contractUuid;
  String? completionDocumentUrl;
  String? completionDocumentName;
  String? completionDocumentType;
  String? createdAt;
  String? updatedAt;

  CompletionFiles(
      {this.completionDocumentUuid,
        this.contractUuid,
        this.completionDocumentUrl,
        this.completionDocumentName,
        this.completionDocumentType,
        this.createdAt,
        this.updatedAt});

  CompletionFiles.fromJson(Map<String, dynamic> json) {
    completionDocumentUuid = json['completion_document_uuid'];
    contractUuid = json['contract_uuid'];
    completionDocumentUrl = json['completion_document_url'];
    completionDocumentName = json['completion_document_name'];
    completionDocumentType = json['completion_document_type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['completion_document_uuid'] = this.completionDocumentUuid;
    data['contract_uuid'] = this.contractUuid;
    data['completion_document_url'] = this.completionDocumentUrl;
    data['completion_document_name'] = this.completionDocumentName;
    data['completion_document_type'] = this.completionDocumentType;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class GisPreviewFiles {
  String? gisAttractedDocumentUuid;
  String? contractUuid;
  String? gisAttractedDocumentUrl;
  String? gisAttractedDocumentName;
  String? gisAttractedDocumentType;
  String? createdAt;
  String? updatedAt;

  GisPreviewFiles(
      {this.gisAttractedDocumentUuid,
        this.contractUuid,
        this.gisAttractedDocumentUrl,
        this.gisAttractedDocumentName,
        this.gisAttractedDocumentType,
        this.createdAt,
        this.updatedAt});

  GisPreviewFiles.fromJson(Map<String, dynamic> json) {
    gisAttractedDocumentUuid = json['gis_attracted_document_uuid'];
    contractUuid = json['contract_uuid'];
    gisAttractedDocumentUrl = json['gis_attracted_document_url'];
    gisAttractedDocumentName = json['gis_attracted_document_name'];
    gisAttractedDocumentType = json['gis_attracted_document_type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['gis_attracted_document_uuid'] = this.gisAttractedDocumentUuid;
    data['contract_uuid'] = this.contractUuid;
    data['gis_attracted_document_url'] = this.gisAttractedDocumentUrl;
    data['gis_attracted_document_name'] = this.gisAttractedDocumentName;
    data['gis_attracted_document_type'] = this.gisAttractedDocumentType;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class TroubleFiles {
  String? troubleDocumentUuid;
  String? contractUuid;
  String? troubleDocumentUrl;
  String? troubleDocumentName;
  String? troubleDocumentType;
  String? createdAt;
  String? updatedAt;

  TroubleFiles(
      {this.troubleDocumentUuid,
        this.contractUuid,
        this.troubleDocumentUrl,
        this.troubleDocumentName,
        this.troubleDocumentType,
        this.createdAt,
        this.updatedAt});

  TroubleFiles.fromJson(Map<String, dynamic> json) {
    troubleDocumentUuid = json['trouble_document_uuid'];
    contractUuid = json['contract_uuid'];
    troubleDocumentUrl = json['trouble_document_url'];
    troubleDocumentName = json['trouble_document_name'];
    troubleDocumentType = json['trouble_document_type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['trouble_document_uuid'] = this.troubleDocumentUuid;
    data['contract_uuid'] = this.contractUuid;
    data['trouble_document_url'] = this.troubleDocumentUrl;
    data['trouble_document_name'] = this.troubleDocumentName;
    data['trouble_document_type'] = this.troubleDocumentType;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class PermissionDigFiles {
  String? permissionDigDocumentUuid;
  String? contractUuid;
  String? permissionDigDocumentUrl;
  String? permissionDigDocumentName;
  String? permissionDigDocumentType;
  String? createdAt;
  String? updatedAt;

  PermissionDigFiles(
      {this.permissionDigDocumentUuid,
        this.contractUuid,
        this.permissionDigDocumentUrl,
        this.permissionDigDocumentName,
        this.permissionDigDocumentType,
        this.createdAt,
        this.updatedAt});

  PermissionDigFiles.fromJson(Map<String, dynamic> json) {
    permissionDigDocumentUuid = json['permission_dig_document_uuid'];
    contractUuid = json['contract_uuid'];
    permissionDigDocumentUrl = json['permission_dig_document_url'];
    permissionDigDocumentName = json['permission_dig_document_name'];
    permissionDigDocumentType = json['permission_dig_document_type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['permission_dig_document_uuid'] = this.permissionDigDocumentUuid;
    data['contract_uuid'] = this.contractUuid;
    data['permission_dig_document_url'] = permissionDigDocumentUrl;
    data['permission_dig_document_name'] = this.permissionDigDocumentName;
    data['permission_dig_document_type'] = this.permissionDigDocumentType;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class ExpensesFiles {
  String? expensesDocumentUuid;
  String? contractUuid;
  String? expensesDocumentUrl;
  String? expensesDocumentName;
  String? expensesDocumentType;
  String? createdAt;
  String? updatedAt;

  ExpensesFiles(
      {this.expensesDocumentUuid,
        this.contractUuid,
        this.expensesDocumentUrl,
        this.expensesDocumentName,
        this.expensesDocumentType,
        this.createdAt,
        this.updatedAt});

  ExpensesFiles.fromJson(Map<String, dynamic> json) {
    expensesDocumentUuid = json['expenses_document_uuid'];
    contractUuid = json['contract_uuid'];
    expensesDocumentUrl = json['expenses_document_url'];
    expensesDocumentName = json['expenses_document_name'];
    expensesDocumentType = json['expenses_document_type'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expenses_document_uuid'] = this.expensesDocumentUuid;
    data['contract_uuid'] = this.contractUuid;
    data['expenses_document_url'] = this.expensesDocumentUrl;
    data['expenses_document_name'] = this.expensesDocumentName;
    data['expenses_document_type'] = this.expensesDocumentType;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class ListLogTrouble {
  int? id;
  String? eventLogUuid;
  String? contractCode;
  String? content;
  String? noteOffer;
  String? userSetTrouble;
  String? tagTrouble;
  String? tagProcess;
  String? userProcess;
  String? createdAt;
  String? updatedAt;

  ListLogTrouble(
      {this.id,
        this.eventLogUuid,
        this.contractCode,
        this.content,
        this.noteOffer,
        this.userSetTrouble,
        this.tagTrouble,
        this.tagProcess,
        this.userProcess,
        this.createdAt,
        this.updatedAt});

  ListLogTrouble.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    eventLogUuid = json['event_log_uuid'];
    contractCode = json['contract_code'];
    content = json['content'];
    noteOffer = json['note_offer'];
    userSetTrouble = json['user_set_trouble'];
    tagTrouble = json['tag_trouble'];
    tagProcess = json['tag_process'];
    userProcess = json['user_process'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['event_log_uuid'] = this.eventLogUuid;
    data['contract_code'] = this.contractCode;
    data['content'] = this.content;
    data['note_offer'] = this.noteOffer;
    data['user_set_trouble'] = this.userSetTrouble;
    data['tag_trouble'] = this.tagTrouble;
    data['tag_process'] = this.tagProcess;
    data['user_process'] = this.userProcess;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
