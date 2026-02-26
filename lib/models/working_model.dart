class WorkingModel {
  bool? contractIsTrouble;
  String? locationClock;
  bool? updateConstructionInfo;
  String? contractUuid;
  String? confirmPerson;
  String? confirmPersonDepartment;
  int? trackingNumber;
  String? contractTroubleReason;

  WorkingModel(
      {this.contractIsTrouble,
        this.locationClock,
        this.updateConstructionInfo,
        this.contractUuid,
        this.confirmPerson,
        this.confirmPersonDepartment,
        this.trackingNumber,
        this.contractTroubleReason
      });

  WorkingModel.fromJson(Map<String, dynamic> json) {
    contractIsTrouble = json['contract_is_trouble'];
    locationClock = json['location_clock'];
    updateConstructionInfo = json['updateConstructionInfo'];
    contractUuid = json['contract_uuid'];
    confirmPerson = json['confirm_person'];
    confirmPersonDepartment = json['confirm_person_department'];
    trackingNumber = json['tracking_number'];
    contractTroubleReason = json['contract_trouble_reason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['contract_is_trouble'] = this.contractIsTrouble;
    data['location_clock'] = this.locationClock;
    data['updateConstructionInfo'] = this.updateConstructionInfo;
    data['contract_uuid'] = this.contractUuid;
    data['confirm_person'] = this.confirmPerson;
    data['confirm_person_department'] = this.confirmPersonDepartment;
    data['tracking_number'] = this.trackingNumber;
    data['contract_trouble_reason'] = this.contractTroubleReason;
    return data;
  }
}
