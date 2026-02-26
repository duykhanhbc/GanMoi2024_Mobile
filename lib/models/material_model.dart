import 'dart:ffi';

class MaterialModel {
  bool? error;
  List<MaterialData>? result;
  String? message;

  MaterialModel({this.error, this.result, this.message});

  MaterialModel.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    if (json['result'] != null) {
      result = <MaterialData>[];
      json['result'].forEach((v) {
        result!.add(new MaterialData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = error;
    if (result != null) {
      data['result'] = result!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MaterialData {
  int? productId;
  int? productGroup;
  String? productCode;
  String? productName;
  String? productUnit;
  double? productQuantity;
  Null? productPricePerItem;
  bool? isDefaultSelected;

  MaterialData(
      {this.productId,
        this.productGroup,
        this.productCode,
        this.productName,
        this.productUnit,
        this.productQuantity,
        this.productPricePerItem,
        this.isDefaultSelected});

  MaterialData.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'];
    productGroup = json['product_group'];
    productCode = json['product_code'];
    productName = json['product_name'];
    productUnit = json['product_unit'];
    productQuantity = json['product_quantity'].toDouble();
    productPricePerItem = json['product_price_per_item'];
    isDefaultSelected = json['is_default_selected'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['product_id'] = this.productId;
    data['product_group'] = this.productGroup;
    data['product_code'] = this.productCode;
    data['product_name'] = this.productName;
    data['product_unit'] = this.productUnit;
    data['product_quantity'] = this.productQuantity;
    data['product_price_per_item'] = this.productPricePerItem;
    data['is_default_selected'] = this.isDefaultSelected;
    return data;
  }
}
