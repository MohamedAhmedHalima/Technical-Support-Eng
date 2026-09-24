class ErrorModel {
  String? message;
  bool? status;
  int? responseCode;
  Object? results;
  // {"responseCode":422,"message":"يجب إدخال كلمة المرور الخاصة بالبريد الإلكتروني الرسمي (@ncec.gov.sa) يرجى التحقق من صحة البيانات والمحاولة مرة أخرى","status":false,"results":null}
  ErrorModel(
      {this.message, this.status, this.responseCode, this.results,});

  ErrorModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    responseCode = json['responseCode'];
    results = json['results'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    data['responseCode'] = responseCode;
    data['results'] = results;
    return data;
  }
}
class Result {
  String? errorMessage;
  String? error;
  String? mainKey;
  String? userName;
  String? token;
  bool? success;

  Result(
      {this.errorMessage,
        this.error,
        this.mainKey,
        this.userName,
        this.token,
        this.success});

  Result.fromJson(Map<String, dynamic> json) {
    errorMessage = json['errorMessage'];
    error = json['error'];
    mainKey = json['mainKey'];
    userName = json['userName'];
    token = json['token'];
    success = json['success'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['errorMessage'] = errorMessage;
    data['error'] = error;
    data['mainKey'] = mainKey;
    data['userName'] = userName;
    data['token'] = token;
    data['success'] = success;
    return data;
  }
}
