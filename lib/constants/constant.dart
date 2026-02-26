import 'dart:convert';
import 'dart:ffi';

import 'package:dichvucapnuoc/models/ListModel.dart';
import 'package:dichvucapnuoc/models/materialsurvey_model.dart';
import 'package:dichvucapnuoc/models/peachbucket_model.dart';

class Constant {
  static const String versionApp = "Phiên bản: 1.0.8";
  static const int loginScreen = 0;
  static const int surveyScreen = 1;
  static const int workingScreen = 2;
  static const int superviseScreen = 3;

  static const List<String> listSearch = <String>[
    'Số hợp đồng',
    'Họ và tên',
    'Số điện thoại',
    "Địa chỉ"
  ];
  static String accessToken = "accessToken";
  static String refreshToken = "refreshToken";
  static String userApp = "userApp";
  static String passApp = "passApp";
  static const List<String> freeContracts = <String>[
    'miễn phí',
    'có phí',
  ];
  static const List<String> statusContracts = <String>[
    'Bình thường',
    'Trở ngại',
  ];
  static const List<String> listSizeWaterMeter = <String>[
    '15mm',
    '25mm',
    '50mm',
    '100mm'
  ];
  static List<ListModel> listDefaultPipe = <ListModel>[
    ListModel(label: 'Không có', value: 'false'),
    ListModel(label: 'Có ống cái', value: 'true'),
  ];
  static const List<String> listPermissionConstruction = <String>[
    'Có xin phép',
    'Không xin phép',
  ];
  static const List<String> listPosisionWaterMeter = <String>[
    '',
    'Bên trái',
    'Bên phải',
    "Lên trên",
    "Xuống dưới"
  ];
  static List<ListModel> listStreetFrontage = <ListModel>[
    ListModel(
      value: "lòng đường/hẻm",
      label: "Lòng đường/hẻm",
    ),
    ListModel(
      value: "vỉa hè",
      label: "Vỉa hè",
    ),
    ListModel(
      value: "other",
      label: "Khác",
    ),
  ];
  static const List<String> listPipeTypes = <String>[
    '50 HDPE',
    '100 uPVC',
    '125 HDPE',
    '150 uPVC',
    '180 HDPE',
    '200 uPVC',
    '225 HDPE',
  ];
  static const List<String> typePipeMain = <String>[
    '15',
    '20',
  ];
  static const List<String> roadTextures = <String>[
    '',
    'Bê tông nhựa',
    'Bê tông xi măng',
    'Lề bê tông xi măng',
    'Gạch khía',
    'Gạch con sâu',
    'Đất, đá',
    'Gạch terrazo',
    'Gạch bông',
        'Nền gạch',
    'Nền đất',
    'Nền bê tông xi măng',
  ];
  static const List<String> peachBucket = <String>[
    "Ống cái",
    "Đấu nối",
    "Lắp đai",
    "Ống nhánh",
    "Nhà dân"
  ];

  static const List<String> listTroubleSurvey = <String>[
    '',
    'Trở ngại pháp lý cần bổ túc hồ sơ',
    'Không có ống cái',
    'Vị trí cấm đào theo đơn vị quản lý hạ tầng giao thông đường bộ',
    'Thửa đất đang quy hoạch, giải tỏa, cưỡng chế, tranh chấp',
    'Có dấu hiệu vi phạm sử dụng nước',
    'Sân/hẻm chung, nhà cùng địa chỉ',
    'Hẻm công cộng, nhà sàn, kênh rạch',
    'Vị trí cấm đào do mới nâng cấp',
    'Ống chưa tới trước nhà khách hàng',
    'Khu vực do Công ty Kinh doanh Nhà, Đại Phúc, Kim Sơn làm chủ đầu tư chưa bàn giao cho khách hàng',
    'Hủy dịch vụ',
    'Lý do khác',
  ];
  static const List<String> listTroubleWorking = <String>[
    'Không thể lắp đặt đồng hồ nước theo yêu cầu khách hàng',
    'Thiết kế không đúng hiện trạng',
    'Vị trí đặt đồng hồ nước không đúng với địa chỉ/tên người yêu cầu',
    'Thiết kế phủ trùm',
    'Ống cái do tập thể đầu tư (không cho đấu nối)',
    'Không tìm thấy ống cái',
    'Hủy dịch vụ',
    'Lý do khác',
  ];
  static List<PeachBucketRow> listPeachBucketDefaultNo = <PeachBucketRow>[
    PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "ong_cai"),
    PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "dau_noi"),
    PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "lap_dat"),
    PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "ong_nhanh"),
    PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "nha_dan"),
  ];
  final List<PeachBucketRow> listPeachBucketDefaultHave = <PeachBucketRow>[
    PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "lap_dat"),
    PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "ong_nhanh"),
    PeachBucketRow(dai: 0, rong: 0, sau: 0, textTure: "", type: "nha_dan"),
  ];
  static JsonEncoder encoder = JsonEncoder();
  static List<ListModel> listMaterialDefault = <ListModel>[
    ListModel(
      label: '--',
      value: '',
    ),
    ListModel(
        label: 'Vật tư mẫu 15 ly không hộp',
        value: encoder.convert([
          MaterialSurveyModel(activeId: 315, productQuantity: 1),
          MaterialSurveyModel(activeId: 283, productQuantity: 1),
          MaterialSurveyModel(activeId: 239, productQuantity: 1),
          MaterialSurveyModel(activeId: 288, productQuantity: 1),
          MaterialSurveyModel(activeId: 9, productQuantity: 1),
          MaterialSurveyModel(activeId: 286, productQuantity: 1),
          MaterialSurveyModel(activeId: 89, productQuantity: 1),
          MaterialSurveyModel(activeId: 177, productQuantity: 1),
        ])),
    ListModel(
        label: 'Vật tư mẫu 15 ly có hộp',
        value: encoder.convert([
          MaterialSurveyModel(activeId: 315, productQuantity: 1),
          MaterialSurveyModel(activeId: 283, productQuantity: 1),
          MaterialSurveyModel(activeId: 239, productQuantity: 1),
          MaterialSurveyModel(activeId: 288, productQuantity: 1),
          MaterialSurveyModel(activeId: 9, productQuantity: 1),
          MaterialSurveyModel(activeId: 151, productQuantity: 1),
          MaterialSurveyModel(activeId: 208, productQuantity: 1),
          MaterialSurveyModel(activeId: 89, productQuantity: 1),
          MaterialSurveyModel(activeId: 177, productQuantity: 1),
        ])),
    ListModel(
        label: 'Vật tư nâng dời không hộp',
        value: encoder.convert([
          MaterialSurveyModel(activeId: 239, productQuantity: 1),
          MaterialSurveyModel(activeId: 362, productQuantity: 1),
        ])),
    ListModel(
        label: 'Vật tư nâng dời có hộp',
        value: encoder.convert([
          MaterialSurveyModel(activeId: 239, productQuantity: 1),
          MaterialSurveyModel(activeId: 362, productQuantity: 1),
          MaterialSurveyModel(activeId: 208, productQuantity: 2),
          MaterialSurveyModel(activeId: 151, productQuantity: 1),
          MaterialSurveyModel(activeId: 288, productQuantity: 1),
          MaterialSurveyModel(activeId: 89, productQuantity: 2),
          MaterialSurveyModel(activeId: 177, productQuantity: 1),
        ])),
    ListModel(
        label: 'Vật tư ống 50 không hộp',
        value: encoder.convert([
          MaterialSurveyModel(activeId: 973, productQuantity: 1),
          MaterialSurveyModel(activeId: 259, productQuantity: 3),
          MaterialSurveyModel(activeId: 499, productQuantity: 1),
          MaterialSurveyModel(activeId: 764, productQuantity: 1),
          MaterialSurveyModel(activeId: 365, productQuantity: 1),
          MaterialSurveyModel(activeId: 1048, productQuantity: 1),
          MaterialSurveyModel(activeId: 877, productQuantity: 1),
          MaterialSurveyModel(activeId: 1108, productQuantity: 4),
          MaterialSurveyModel(activeId: 306, productQuantity: 1),
          MaterialSurveyModel(activeId: 283, productQuantity: 1),
          MaterialSurveyModel(activeId: 239, productQuantity: 3),
          MaterialSurveyModel(activeId: 290, productQuantity: 1),
          MaterialSurveyModel(activeId: 9, productQuantity: 1),
          MaterialSurveyModel(activeId: 288, productQuantity: 1),
          MaterialSurveyModel(activeId: 89, productQuantity: 1),
          MaterialSurveyModel(activeId: 177, productQuantity: 1),
        ])),
    ListModel(
        label: 'Vật tư ống 50 có hộp',
        value: encoder.convert([
          MaterialSurveyModel(activeId: 973, productQuantity: 1),
          MaterialSurveyModel(activeId: 259, productQuantity: 3),
          MaterialSurveyModel(activeId: 499, productQuantity: 1),
          MaterialSurveyModel(activeId: 764, productQuantity: 1),
          MaterialSurveyModel(activeId: 365, productQuantity: 1),
          MaterialSurveyModel(activeId: 1048, productQuantity: 1),
          MaterialSurveyModel(activeId: 877, productQuantity: 1),
          MaterialSurveyModel(activeId: 1108, productQuantity: 4),
          MaterialSurveyModel(activeId: 306, productQuantity: 1),
          MaterialSurveyModel(activeId: 283, productQuantity: 1),
          MaterialSurveyModel(activeId: 239, productQuantity: 3),
          MaterialSurveyModel(activeId: 9, productQuantity: 1),
          MaterialSurveyModel(activeId: 151, productQuantity: 1),
          MaterialSurveyModel(activeId: 208, productQuantity: 2),
          MaterialSurveyModel(activeId: 288, productQuantity: 1),
          MaterialSurveyModel(activeId: 89, productQuantity: 1),
          MaterialSurveyModel(activeId: 177, productQuantity: 1),
        ])),
  ];
  static List<MaterialSurveyModel> listMaterial15NoBox = <MaterialSurveyModel>[
    MaterialSurveyModel(activeId: 315, productQuantity: 1),
    MaterialSurveyModel(activeId: 283, productQuantity: 1),
    MaterialSurveyModel(activeId: 239, productQuantity: 1),
    MaterialSurveyModel(activeId: 288, productQuantity: 1),
    MaterialSurveyModel(activeId: 9, productQuantity: 1),
    MaterialSurveyModel(activeId: 286, productQuantity: 1),
    MaterialSurveyModel(activeId: 89, productQuantity: 1),
    MaterialSurveyModel(activeId: 177, productQuantity: 1),
  ];
}
