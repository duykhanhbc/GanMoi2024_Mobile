import 'dart:ffi';
import 'dart:io';

class SurveyModel{
   String? dma_code;
   String? book_code;
   String? page_survey_note;
   String? contract_fee_value;
    String? street_texture_value;

    String? street_texture_digging_value;
   String? street_frontage_value;
    String? pipe_size_value;
   String? default_pipe_value;
    String? pipe_type_value;
    String? material_information;
    String? contract_uuid;
    String? confirm_person;
    String? confirm_person_department;
    int? tracking_number;
    bool? no_need_permission;
    List<File>? files;
    bool? contract_is_trouble;
    String? contract_trouble_reason;
    bool? contract_trouble_reason_other;
    double? latitude;
   double? longitude;


   SurveyModel({
    this.dma_code ,
     this.book_code,
    this.page_survey_note ,
    this.contract_fee_value ,
    this.street_texture_value ,
    this.street_texture_digging_value ,
    this.street_frontage_value ,
    this.pipe_size_value ,
    this.default_pipe_value,
    this. pipe_type_value,
     this.material_information,
     this.contract_uuid,
     this.confirm_person,
     this.confirm_person_department,
    this.tracking_number ,
     this.no_need_permission,
    this.files ,
     this.contract_is_trouble,
     this.contract_trouble_reason,
     this.contract_trouble_reason_other,
     this.latitude,
     this.longitude

  }
  );
}