class LoginModel {
  bool? error;
  DataLogin? data;
  String? message;

  LoginModel({this.error, this.data, this.message});

  LoginModel.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    data = json['data'] != null ? DataLogin.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  <String, dynamic>{};
    data['error'] = error;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = message;
    return data;
  }
}

class DataLogin {
  String? username;
  String? roleName;
  String? departmentName;
  String? ipLogin;
  bool? attributeStatus;
  String? pageViews;
  String? pagePaths;
  String? staffCode;
  String? fullName;
  String? userUuid;
  String? refreshToken;
  String? accessToken;

  DataLogin(
      {this.username,
      this.roleName,
      this.departmentName,
      this.ipLogin,
      this.attributeStatus,
      this.pageViews,
      this.pagePaths,
      this.staffCode,
      this.fullName,
      this.userUuid,
      this.refreshToken,
      this.accessToken});

  DataLogin.fromJson(Map<String, dynamic> json) {
    username = json['username'];
    roleName = json['role_name'];
    departmentName = json['department_name'];
    ipLogin = json['ip_login'];
    attributeStatus = json['attribute_status'];
    pageViews = json['page_views'];
    pagePaths = json['page_paths'];
    staffCode = json['staff_code'];
    fullName = json['full_name'];
    userUuid = json['user_uuid'];
    refreshToken = json['refreshToken'];
    accessToken = json['accessToken'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['username'] = username;
    data['role_name'] = roleName;
    data['department_name'] = departmentName;
    data['ip_login'] = ipLogin;
    data['attribute_status'] = attributeStatus;
    data['page_views'] = pageViews;
    data['page_paths'] = pagePaths;
    data['staff_code'] = staffCode;
    data['full_name'] = fullName;
    data['user_uuid'] = userUuid;
    data['refreshToken'] = refreshToken;
    data['accessToken'] = accessToken;
    return data;
  }
}
