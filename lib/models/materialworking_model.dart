class MaterialWorkingModel {
  int? colId;
  String? colProductCode;
  String? colProductName;
  double? colProductQuantity;
  String? colProductUnit;

  MaterialWorkingModel(
      {this.colId,
        this.colProductCode,
        this.colProductName,
        this.colProductQuantity,
        this.colProductUnit});

  MaterialWorkingModel.fromJson(Map<String, dynamic> json) {
    colId = json['col_id'];
    colProductCode = json['col_product_code'];
    colProductName = json['col_product_name'];
    colProductQuantity = json['col_product_quantity'];
    colProductUnit = json['col_product_unit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['col_id'] = this.colId;
    data['col_product_code'] = this.colProductCode;
    data['col_product_name'] = this.colProductName;
    data['col_product_quantity'] = this.colProductQuantity;
    data['col_product_unit'] = this.colProductUnit;
    return data;
  }
}