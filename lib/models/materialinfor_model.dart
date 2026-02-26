import 'dart:ffi';

class MaterialInfoModel {
  bool? isChecked;
  int? activeId;
  List<Data>? data;

  MaterialInfoModel({this.isChecked, this.activeId, this.data});

  MaterialInfoModel.fromJson(Map<String, dynamic> json) {
    isChecked = json['isChecked'];
    activeId = json['activeId'];
    if (activeId != null) {
      if (json['data'] != null) {
        data = <Data>[];
        json['data'].forEach((v) {
          data!.add(new Data.fromJson(v));
        });
      }
    }else{
      data = <Data>[];
        
          data!.add(new Data.fromJson(json['data']));
        
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['isChecked'] = this.isChecked;
    data['activeId'] = this.activeId;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? productId;
  int? productGroup;
  String? productName;
  String? productUnit;
  Double? productQuantity;
  int? productPricePerItem;
  bool? isDefaultSelected;

  Data(
      {this.productId,
      this.productGroup,
      this.productName,
      this.productUnit,
      this.productQuantity,
      this.productPricePerItem,
      this.isDefaultSelected});

  Data.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'];
    productGroup = json['product_group'];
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
    data['product_name'] = this.productName;
    data['product_unit'] = this.productUnit;
    data['product_quantity'] = this.productQuantity;
    data['product_price_per_item'] = this.productPricePerItem;
    data['is_default_selected'] = this.isDefaultSelected;
    return data;
  }
}
