class GetAllNotificationList {
  String? message;
  bool? success;
  int? errorCode;
  Result? result;
  bool? isActive;

  GetAllNotificationList(
      {this.message, this.success, this.errorCode, this.result, this.isActive});

  GetAllNotificationList.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    success = json['success'];
    errorCode = json['errorCode'];
    result =
    json['result'] != null ?   Result.fromJson(json['result']) : null;
    isActive = json['isActive'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['success'] = success;
    data['errorCode'] = errorCode;
    if (result != null) {
      data['result'] = result!.toJson();
    }
    data['isActive'] = isActive;
    return data;
  }
}

class Result {
  int? totalCount;
  int? pagesCount;
  int? totalUnOpenedCount;
  List<AllNotificationData>? data;

  Result(
      {this.totalCount, this.pagesCount, this.totalUnOpenedCount, this.data});

  Result.fromJson(Map<String, dynamic> json) {
    totalCount = json['totalCount'];
    pagesCount = json['pagesCount'];
    totalUnOpenedCount = json['totalUnOpenedCount'];
    if (json['data'] != null) {
      data = <AllNotificationData>[];
      json['data'].forEach((v) {
        data!.add(AllNotificationData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['totalCount'] = totalCount;
    data['pagesCount'] = pagesCount;
    data['totalUnOpenedCount'] = totalUnOpenedCount;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AllNotificationData {
  String? id;
  bool? isOpened;
  String? userId;
  String? requestOrder;
  String? taskId;
  String? eventType;
  String? message;
  String? service;
  String? notificationColor;
  int? notificationStatus;
  String? dateCreated;

  AllNotificationData(
      {this.id,
        this.isOpened,
        this.userId,
        this.requestOrder,
        this.taskId,
        this.eventType,
        this.message,
        this.service,
        this.notificationColor,
        this.notificationStatus,
        this.dateCreated});

  AllNotificationData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    isOpened = json['isOpened'];
    userId = json['userId'];
    requestOrder = json['requestOrder'];
    taskId = json['taskId'];
    eventType = json['eventType'];
    message = json['message'];
    service = json['service'];
    notificationColor = json['notificationColor'];
    notificationStatus = json['notificationStatus'];
    dateCreated = json['dateCreated'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['isOpened'] = isOpened;
    data['userId'] = userId;
    data['requestOrder'] = requestOrder;
    data['taskId'] = taskId;
    data['eventType'] = eventType;
    data['message'] = message;
    data['service'] = service;
    data['notificationColor'] = notificationColor;
    data['notificationStatus'] = notificationStatus;
    data['dateCreated'] = dateCreated;
    return data;
  }
}
