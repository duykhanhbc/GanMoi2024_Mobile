class DmaModel {
  final String? areaCode;

  DmaModel({this.areaCode});

  factory DmaModel.fromJson(Map<String, dynamic> json) {
    return DmaModel(
      areaCode: json['area_code'],
    );
  }
}