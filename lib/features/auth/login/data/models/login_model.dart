import 'package:environment/features/auth/login/data/models/user_model.dart';

class UserResult {
  int? id;
  String? fullname;
  String? email;
  String? token;
  bool? isActive;
  String? monitorFlag;
  String? photo;
  int? status;
  int? contractID;
  int? roleId;
  String? role;
  String? userType;
  String? mobile;
  String? address;
  int? openingRangeInMetres;

  User? user;

  UserResult({
    this.id,
    this.fullname,
    this.email,
    this.token,
    this.isActive,
    this.monitorFlag,
    this.photo,
    this.status,
    this.contractID,
    this.roleId,
    this.role,
    this.userType,
    this.mobile,
    this.address,
    this.openingRangeInMetres,
    this.user,
  });

  factory UserResult.fromJson(Map<String, dynamic> json) {
    return UserResult(
      id: json['id'],
      fullname: json['fullname'],
      email: json['email'],
      token: json['token'],
      isActive: json['isActive'],
      monitorFlag: json['monitorFlag'],
      photo: json['photo'],
      status: json['status'],
      contractID: json['contractID'],
      roleId: json['roleId'],
      role: json['role'],
      userType: json['userType'],
      mobile: json['mobile'],
      address: json['address'],
      openingRangeInMetres: json['openingRangeInMetres'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson({bool includeToken = true}) => {
    "id": id,
    "fullname": fullname,
    "email": email,
    if (includeToken) "token": token,
    "isActive": isActive,
    "monitorFlag": monitorFlag,
    "photo": photo,
    "status": status,
    "contractID": contractID,
    "roleId": roleId,
    "role": role,
    "userType": userType,
    "mobile": mobile,
    "address": address,
    "openingRangeInMetres": openingRangeInMetres,
    "user": user?.toJson(),
  };

  UserResult copyWith({
    int? id,
    String? fullname,
    String? email,
    String? token,
    bool? isActive,
    String? monitorFlag,
    String? photo,
    int? status,
    int? contractID,
    int? roleId,
    String? role,
    String? userType,
    String? mobile,
    String? address,
    int? openingRangeInMetres,
    User? user,
  }) {
    return UserResult(
      id: id ?? this.id,
      fullname: fullname ?? this.fullname,
      email: email ?? this.email,
      token: token ?? this.token,
      isActive: isActive ?? this.isActive,
      monitorFlag: monitorFlag ?? this.monitorFlag,
      photo: photo ?? this.photo,
      status: status ?? this.status,
      contractID: contractID ?? this.contractID,
      roleId: roleId ?? this.roleId,
      role: role ?? this.role,
      userType: userType ?? this.userType,
      mobile: mobile ?? this.mobile,
      address: address ?? this.address,
      openingRangeInMetres:
      openingRangeInMetres ?? this.openingRangeInMetres,
      user: user ?? this.user,
    );
  }
}
