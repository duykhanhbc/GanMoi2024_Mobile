import 'dart:io';

class SupperVisorModel{
  String? page_supervision_note;
  String? contract_uuid;
  String? confirm_person;
  String? confirm_person_department;
  int? tracking_number;
  bool? constructionSupervisorConfirm;
  bool? constructionRecheck;
  List<File>? listFile;

  SupperVisorModel({
    this.page_supervision_note,
    this.contract_uuid,
    this.confirm_person,
    this.confirm_person_department,
    this.tracking_number,
    this.constructionSupervisorConfirm,
    this.listFile,
    this.constructionRecheck
  }
  );
}