/*
// Example Usage
Map<String, dynamic> map = jsonDecode(<myJSONString>);
var myRootNode = Root.fromJson(map);
*/
class DauNoi {
  double? dai;
  double? rong;
  double? sau;

  DauNoi({this.dai, this.rong, this.sau});

  DauNoi.fromJson(Map<String, dynamic> json) {
    dai = json['dai'] !=null?json['dai'].toDouble():null;
    rong = json['rong'] !=null?json['rong'].toDouble():null;
    sau = json['sau'] !=null?json['sau'].toDouble():null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['dai'] = dai;
    data['rong'] = rong;
    data['sau'] = sau;
    return data;
  }
}

class LapDat {
  double? dai;
  double? rong;
  double? sau;

  LapDat({this.dai, this.rong, this.sau});

  LapDat.fromJson(Map<String, dynamic> json) {
    dai = json['dai'] !=null?json['dai'].toDouble():null;
    rong = json['rong'] !=null?json['rong'].toDouble():null;
    sau = json['sau'] !=null?json['sau'].toDouble():null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['dai'] = dai;
    data['rong'] = rong;
    data['sau'] = sau;
    return data;
  }
}

class NhaDan {
  double? sau;
  double? dai;
  double? rong;

  NhaDan({this.sau, this.dai, this.rong});

  NhaDan.fromJson(Map<String, dynamic> json) {
    dai = json['dai'] !=null?json['dai'].toDouble():null;
    rong = json['rong'] !=null?json['rong'].toDouble():null;
    sau = json['sau'] !=null?json['sau'].toDouble():null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['sau'] = sau;
    data['dai'] = dai;
    data['rong'] = rong;
    return data;
  }
}

class OngCai {
  double? dai;
  double? rong;
  double? sau;

  OngCai({this.dai, this.rong, this.sau});

  OngCai.fromJson(Map<String, dynamic> json) {
    dai = json['dai'] !=null?json['dai'].toDouble():null;
    rong = json['rong'] !=null?json['rong'].toDouble():null;
    sau = json['sau'] !=null?json['sau'].toDouble():null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['dai'] = dai;
    data['rong'] = rong;
    data['sau'] = sau;
    return data;
  }
}

class OngNhanh {
  double? dai;
  double? rong;
  double? sau;

  OngNhanh({this.dai, this.rong, this.sau});

  OngNhanh.fromJson(Map<String, dynamic> json) {
    dai = json['dai'] !=null?json['dai'].toDouble():null;
    rong = json['rong'] !=null?json['rong'].toDouble():null;
    sau = json['sau'] !=null?json['sau'].toDouble():null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['dai'] = dai;
    data['rong'] = rong;
    data['sau'] = sau;
    return data;
  }
}

class PeachBucketModel {
  OngCai? ongcai;
  DauNoi? daunoi;
  LapDat? lapdat;
  OngNhanh? ongnhanh;
  NhaDan? nhadan;

  PeachBucketModel(
      {this.ongcai, this.daunoi, this.lapdat, this.ongnhanh, this.nhadan});

  PeachBucketModel.fromJson(Map<String, dynamic> json) {
    ongcai = json['ong_cai'] != null ? OngCai?.fromJson(json['ong_cai']) : null;
    daunoi = json['dau_noi'] != null ? DauNoi?.fromJson(json['dau_noi']) : null;
    lapdat = json['lap_dat'] != null ? LapDat?.fromJson(json['lap_dat']) : null;
    ongnhanh = json['ong_nhanh'] != null
        ? OngNhanh?.fromJson(json['ong_nhanh'])
        : null;
    nhadan = json['nha_dan'] != null ? NhaDan?.fromJson(json['nha_dan']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['ong_cai'] = ongcai!.toJson();
    data['dau_noi'] = daunoi!.toJson();
    data['lap_dat'] = lapdat!.toJson();
    data['ong_nhanh'] = ongnhanh!.toJson();
    data['nha_dan'] = nhadan!.toJson();
    return data;
  }
}
class PeachBucketOngCaiModel {

  OngCai? ongcai;


  PeachBucketOngCaiModel(
      {this.ongcai});

  PeachBucketOngCaiModel.fromJson(Map<String, dynamic> json) {

    ongcai = json['ong_cai'] != null ? OngCai?.fromJson(json['ong_cai']) : null;

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();

    data['ong_cai'] = ongcai!.toJson();
    return data;
  }
}
class PeachBucketDauNoiModel {

  DauNoi? daunoi;


  PeachBucketDauNoiModel(
      {this.daunoi});

  PeachBucketDauNoiModel.fromJson(Map<String, dynamic> json) {

    daunoi = json['dau_noi'] != null ? DauNoi?.fromJson(json['dau_noi']) : null;

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();

    data['dau_noi'] = daunoi!.toJson();
    return data;
  }
}
class PeachBucketLapDatModel {

  LapDat? lapdat;


  PeachBucketLapDatModel(
      {this.lapdat});

  PeachBucketLapDatModel.fromJson(Map<String, dynamic> json) {

    lapdat = json['lap_dat'] != null ? LapDat?.fromJson(json['lap_dat']) : null;

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();

    data['lap_dat'] = lapdat!.toJson();
    return data;
  }
}
class PeachBucketOngNhanhModel {

  OngNhanh? ongnhanh;


  PeachBucketOngNhanhModel(
      {this.ongnhanh});

  PeachBucketOngNhanhModel.fromJson(Map<String, dynamic> json) {

    ongnhanh = json['ong_nhanh'] != null
        ? OngNhanh?.fromJson(json['ong_nhanh'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();

    data['ong_nhanh'] = ongnhanh!.toJson();
    return data;
  }
}
class PeachBucketNhaDanModel {

  NhaDan? nhadan;


  PeachBucketNhaDanModel(
      {this.nhadan});

  PeachBucketNhaDanModel.fromJson(Map<String, dynamic> json) {

    nhadan = json['nha_dan'] != null ? NhaDan?.fromJson(json['nha_dan']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();

    data['nha_dan'] = nhadan!.toJson();
    return data;
  }
}

class PeachBucketRow {
  double? dai;
  double? rong;
  double? sau;
  String? type;
  String? textTure;

  PeachBucketRow({this.dai, this.rong, this.sau, this.type, this.textTure});
}
