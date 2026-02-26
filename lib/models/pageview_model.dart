class PageViewModel {
  int? id;
  String? name;
  String? path;

  PageViewModel({this.id, this.name, this.path});

  PageViewModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];

    path = json['path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;

    data['path'] = this.path;
    return data;
  }
}
