class SearchWithTextResponse {
  int? responseCode;
  String? message;
  bool? status;
  List<Company>? results;

  SearchWithTextResponse({
    this.responseCode,
    this.message,
    this.status,
    this.results,
  });

  factory SearchWithTextResponse.fromJson(Map<String, dynamic> json) {
    return SearchWithTextResponse(
      responseCode: json['responseCode'],
      message: json['message'],
      status: json['status'],
      results: (json['results'] as List?)
          ?.map((e) => Company.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    "responseCode": responseCode,
    "message": message,
    "status": status,
    "results": results?.map((e) => e.toJson()).toList(),
  };

  SearchWithTextResponse copyWith({
    int? responseCode,
    String? message,
    bool? status,
    List<Company>? results,
  }) {
    return SearchWithTextResponse(
      responseCode: responseCode ?? this.responseCode,
      message: message ?? this.message,
      status: status ?? this.status,
      results: results ?? this.results,
    );
  }
}
class Company {
  int? id;
  String? name;
  String? code;

  Company({
    this.id,
    this.name,
    this.code,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: json['id'],
      name: json['name'],
      code: json['code'],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "code": code,
  };

  Company copyWith({
    int? id,
    String? name,
    String? code,
  }) {
    return Company(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
    );
  }
}