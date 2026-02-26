class ResponseModel {
  bool? error;
  dynamic? data;
  String? message;

  ResponseModel({this.error, this.data, this.message});

  ResponseModel.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    data = json['data'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = this.error;
    data['data'] = this.data;
    data['message'] = this.message;
    return data;
  }
}