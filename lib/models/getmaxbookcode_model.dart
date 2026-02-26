class GetMaxBookCodeModel {
  int? status;
  String? message;
  String? maxNumb;

  GetMaxBookCodeModel({this.status, this.message, this.maxNumb});

  GetMaxBookCodeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    maxNumb = json['maxNumb'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = this.status;
    data['message'] = this.message;
    data['maxNumb'] = this.maxNumb;
    return data;
  }
}
