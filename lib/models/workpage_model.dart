class WorkpageModel {
  bool? error;
  DataWorkPage? data;
  String? message;

  WorkpageModel({this.error, this.data, this.message});

  WorkpageModel.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    data = json['data'] != null ? new DataWorkPage.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = this.error;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    return data;
  }
}

class DataWorkPage {

  String? dhnCode;
  String? dhnSize;
  String? dhnIndexNew;
  String? dhnIndexOld;
  String? dhnStatusLead;
  String? dhnSetLead;
  String? flowmeterCode;
  String? verifyUnit;
  String? verifyDate;


  DataWorkPage(
      {
        this.dhnCode,
        this.dhnSize,
        this.dhnIndexNew,
        this.dhnIndexOld,
        this.dhnStatusLead,
        this.dhnSetLead,
        this.flowmeterCode,
        this.verifyUnit,
        this.verifyDate,
      });

  DataWorkPage.fromJson(Map<String, dynamic> json) {

    dhnCode = json['dhn_code'];
    dhnSize = json['dhn_size'];
    dhnIndexNew = json['dhn_index_new'];
    dhnIndexOld = json['dhn_index_old'];
    dhnStatusLead = json['dhn_status_lead'];
    dhnSetLead = json['dhn_set_lead'];
    flowmeterCode = json['flowmeter_code'];
    verifyUnit = json['verify_unit'];
    verifyDate = json['verify_date'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['dhn_code'] = this.dhnCode;
    data['dhn_size'] = this.dhnSize;
    data['dhn_index_new'] = this.dhnIndexNew;
    data['dhn_index_old'] = this.dhnIndexOld;
    data['dhn_status_lead'] = this.dhnStatusLead;
    data['dhn_set_lead'] = this.dhnSetLead;
    data['flowmeter_code'] = this.flowmeterCode;
    data['verify_unit'] = this.verifyUnit;
    data['verify_date'] = this.verifyDate;
    return data;
  }
}
