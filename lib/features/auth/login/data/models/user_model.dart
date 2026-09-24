class User {
  String? firstName;
  String? lastName;
  String? userName;
  String? email;
  String? passwordHash;
  String? salt;
  int? gender;
  String? mobileNumber;
  bool? isFirstLogIn;
  bool? showAllInspections;
  bool? hasAllCities;
  bool? forOrganizations;
  bool? forStations;

  List<InspectorTypeUser>? inspectorTypeUsers;

  User({
    this.firstName,
    this.lastName,
    this.userName,
    this.email,
    this.passwordHash,
    this.salt,
    this.gender,
    this.mobileNumber,
    this.isFirstLogIn,
    this.showAllInspections,
    this.hasAllCities,
    this.forOrganizations,
    this.forStations,
    this.inspectorTypeUsers,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      firstName: json['firstName'],
      lastName: json['lastName'],
      userName: json['userName'],
      email: json['email'],
      passwordHash: json['passwordHash'],
      salt: json['salt'],
      gender: json['gender'],
      mobileNumber: json['mobileNumber'],
      isFirstLogIn: json['isFirstLogIn'],
      showAllInspections: json['showAllInspections'],
      hasAllCities: json['hasAllCities'],
      forOrganizations: json['forOrganizations'],
      forStations: json['forStations'],
      inspectorTypeUsers: (json['inspectorTypeUsers'] as List?)
          ?.map((e) => InspectorTypeUser.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    "firstName": firstName,
    "lastName": lastName,
    "userName": userName,
    "email": email,
    "passwordHash": passwordHash,
    "salt": salt,
    "gender": gender,
    "mobileNumber": mobileNumber,
    "isFirstLogIn": isFirstLogIn,
    "showAllInspections": showAllInspections,
    "hasAllCities": hasAllCities,
    "forOrganizations": forOrganizations,
    "forStations": forStations,
    "inspectorTypeUsers":
    inspectorTypeUsers?.map((e) => e.toJson()).toList(),
  };

  User copyWith({
    String? firstName,
    String? lastName,
    String? userName,
    String? email,
    String? passwordHash,
    String? salt,
    int? gender,
    String? mobileNumber,
    bool? isFirstLogIn,
    bool? showAllInspections,
    bool? hasAllCities,
    bool? forOrganizations,
    bool? forStations,
    List<InspectorTypeUser>? inspectorTypeUsers,
  }) {
    return User(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      userName: userName ?? this.userName,
      email: email ?? this.email,
      passwordHash: passwordHash ?? this.passwordHash,
      salt: salt ?? this.salt,
      gender: gender ?? this.gender,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      isFirstLogIn: isFirstLogIn ?? this.isFirstLogIn,
      showAllInspections:
      showAllInspections ?? this.showAllInspections,
      hasAllCities: hasAllCities ?? this.hasAllCities,
      forOrganizations: forOrganizations ?? this.forOrganizations,
      forStations: forStations ?? this.forStations,
      inspectorTypeUsers:
      inspectorTypeUsers ?? this.inspectorTypeUsers,
    );
  }
}
class InspectorTypeUser {
  int? id;
  int? userId;
  int? inspectorTypeId;
  double? inspectorTargetDay;

  InspectorTypeUser({
    this.id,
    this.userId,
    this.inspectorTypeId,
    this.inspectorTargetDay,
  });

  factory InspectorTypeUser.fromJson(Map<String, dynamic> json) {
    return InspectorTypeUser(
      id: json['id'],
      userId: json['userId'],
      inspectorTypeId: json['inspectorTypeId'],
      inspectorTargetDay:
      (json['inspectorTargetDay'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "userId": userId,
    "inspectorTypeId": inspectorTypeId,
    "inspectorTargetDay": inspectorTargetDay,
  };

  InspectorTypeUser copyWith({
    int? id,
    int? userId,
    int? inspectorTypeId,
    double? inspectorTargetDay,
  }) {
    return InspectorTypeUser(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      inspectorTypeId:
      inspectorTypeId ?? this.inspectorTypeId,
      inspectorTargetDay:
      inspectorTargetDay ?? this.inspectorTargetDay,
    );
  }
}