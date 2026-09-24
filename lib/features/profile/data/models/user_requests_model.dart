class UserRequestsModel {
  String? message;
  bool? success;
  Result? result;

  UserRequestsModel({this.message, this.success, this.result});

  UserRequestsModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    success = json['success'];
    result =
    json['result'] != null ? Result.fromJson(json['result']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['success'] = success;
    if (result != null) {
      data['result'] = result!.toJson();
    }
    return data;
  }
}

class Result {
  List<Data>? data;

  Result({this.data});

  Result.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  Status? status;
  int? count;

  Data({this.status, this.count});

  Data.fromJson(Map<String, dynamic> json) {
    status =
    json['status'] != null ? Status.fromJson(json['status']) : null;
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (status != null) {
      data['status'] = status!.toJson();
    }
    data['count'] = count;
    return data;
  }
}

class Status {
  String? name;
  String? statusCode;
  String? statusColor;
  String? parent;
  int? id;

  Status({this.name, this.statusCode, this.statusColor, this.parent, this.id});

  Status.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    statusCode = json['statusCode'];
    statusColor = json['statusColor'];
    parent = json['parent'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['statusCode'] = statusCode;
    data['statusColor'] = statusColor;
    data['parent'] = parent;
    data['id'] = id;
    return data;
  }
}
