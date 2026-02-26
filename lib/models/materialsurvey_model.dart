import 'dart:ffi';

class MaterialSurveyModel {
  int? activeId;
  double? productQuantity;

  MaterialSurveyModel({this.activeId, this.productQuantity});

  MaterialSurveyModel.fromJson(Map<String, dynamic> json) {
    activeId = json['activeId'];
    productQuantity = json['product_quantity'].toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['activeId'] = activeId;
    data['product_quantity'] = productQuantity;
    return data;
  }
}