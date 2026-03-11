import 'package:dichvucapnuoc/models/materialworking_model.dart';

class DataTableWorking {
  int? id;
  String? position;
  String? workName;
  String? point;
  String? type;
  String? unit;
  int? order;
  String? troubleExpiredDate;
  double? l;
  double? b;
  double? h;
  String? totalCount;
  double? valueBag;
  double? total;

  DataTableWorking(
      {this.id,
        this.position,
        this.workName,
        this.point,
        this.type,
        this.unit,
        this.order,
        this.troubleExpiredDate,
        this.l,
        this.b,
        this.h,
        this.totalCount,
        this.valueBag,
        this.total
      });

  DataTableWorking.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    position = json['position'];
    workName = json['workName'];
    point = json['point'];
    type = json['type'];
    unit = json['unit'];
    order = json['order'];
    troubleExpiredDate = json['troubleExpiredDate'];
    l = json['L']!=null?json['L'].toDouble():null;
    b = json['B']!=null?json['B'].toDouble():null;
    h = json['h']!=null?json['h'].toDouble():null;
    totalCount = json['totalCount'].toString();
    valueBag = json['value_bag']!=null?json['value_bag'].toDouble():null;
    total =json['total']!=null?json['total'].toDouble():null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['position'] = this.position;
    data['workName'] = this.workName;
    data['point'] = this.point;
    data['type'] = this.type;
    data['unit'] = this.unit;
    data['order'] = this.order;
    data['troubleExpiredDate'] = this.troubleExpiredDate;
    data['L'] = this.l;
    data['B'] = this.b;
    data['h'] = this.h;
    data['totalCount'] = this.totalCount;
    data['value_bag'] = this.valueBag;
    data['total'] = this.total;
    return data;
  }
}
class ReportWorkingModel {
  List<DataTableWorking> ?nghiemthuDaoDuong;
  List<DataTableWorking> ?nghiemthuTaiLap;
  List<MaterialWorkingModel> ?nghiemthuLapDat;
  List<DataTableWorking>? nghiemthuCatMatDuong;

  ReportWorkingModel(
      {this.nghiemthuDaoDuong, this.nghiemthuTaiLap, this.nghiemthuLapDat, this.nghiemthuCatMatDuong,});

  ReportWorkingModel.fromJson(Map<String, dynamic> json) {
    if (json['nghiemthu_dao_duong'] != null) {
      nghiemthuDaoDuong = [];
      json['nghiemthu_dao_duong'].forEach((v) {
        nghiemthuDaoDuong?.add(new DataTableWorking.fromJson(v));
      });
    }
    if (json['nghiemthu_tai_lap'] != null) {
      nghiemthuTaiLap =[];
      json['nghiemthu_tai_lap'].forEach((v) {
        nghiemthuTaiLap?.add(new DataTableWorking.fromJson(v));
      });
    }
    if (json['nghiemthu_lap_dat'] != null) {
      nghiemthuLapDat = [];
      json['nghiemthu_lap_dat'].forEach((v) {
        nghiemthuLapDat?.add(new MaterialWorkingModel.fromJson(v));
      });
    }
    if (json['nghiemthu_cat_mat_duong'] != null) {
      nghiemthuCatMatDuong = [];
      json['nghiemthu_cat_mat_duong'].forEach((v) {
        nghiemthuCatMatDuong?.add(DataTableWorking.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.nghiemthuDaoDuong != null) {
      data['nghiemthu_dao_duong'] =
          this.nghiemthuDaoDuong?.map((v) => v.toJson()).toList();
    }
    if (this.nghiemthuTaiLap != null) {
      data['nghiemthu_tai_lap'] =
          this.nghiemthuTaiLap?.map((v) => v.toJson()).toList();
    }
    if (this.nghiemthuLapDat != null) {
      data['nghiemthu_lap_dat'] =
          this.nghiemthuLapDat?.map((v) => v.toJson()).toList();
    }
    if (this.nghiemthuCatMatDuong != null) {
      data['nghiemthu_cat_mat_duong'] =
          this.nghiemthuCatMatDuong?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
