class UserDataModel {
  String? message;
  bool? success;
  Result? result;

  UserDataModel({this.message, this.success, this.result});

  UserDataModel.fromJson(Map<String, dynamic> json) {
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
  UserModelData? data;

  Result({this.data});

  Result.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? UserModelData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class UserModelData {
  String? whenCreated;
  String? name;
  String? nameEn;
  String? givenName;
  String? jobTitle;
  String? mail;
  String? departmentName;
  String? phone;
  String? photo;
  bool? isActive;
  String? displayNameErp;
  String? mailNickname;
  String? shareURL;
  String? userAccountControl;
  String? directReports;
  bool? hasSub;
  String? managerData;
  String? subOrdinates;
  String? hiringDate;
  String? permissions;
  String? userProfileInfoERP;
  UserProfileInfoAd? userProfileInfoAd;

  UserModelData(
      {this.whenCreated,
        this.name,
        this.nameEn,
        this.givenName,
        this.jobTitle,
        this.mail,
        this.departmentName,
        this.phone,
        this.photo,
        this.isActive,
        this.displayNameErp,
        this.mailNickname,
        this.shareURL,
        this.userAccountControl,
        this.directReports,
        this.hasSub,
        this.managerData,
        this.subOrdinates,
        this.hiringDate,
        this.permissions,
        this.userProfileInfoERP,
        this.userProfileInfoAd});

  UserModelData.fromJson(Map<String, dynamic> json) {
    whenCreated = json['whenCreated'];
    name = json['name'];
    nameEn = json['nameEn'];
    givenName = json['givenName'];
    jobTitle = json['jobTitle'];
    mail = json['mail'];
    departmentName = json['departmentName'];
    phone = json['phone'];
    photo = json['photo'];
    isActive = json['isActive'];
    displayNameErp = json['displayNameErp'];
    mailNickname = json['mailNickname'];
    shareURL = json['shareURL'];
    userAccountControl = json['userAccountControl'];
    directReports = json['directReports'];
    hasSub = json['hasSub'];
    managerData = json['managerData'];
    subOrdinates = json['subOrdinates'];
    hiringDate = json['hiringDate'];
    permissions = json['permissions'];
    userProfileInfoERP = json['userProfileInfoERP'];
    userProfileInfoAd = json['userProfileInfoAd'] != null
        ? UserProfileInfoAd.fromJson(json['userProfileInfoAd'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['whenCreated'] = whenCreated;
    data['name'] = name;
    data['nameEn'] = nameEn;
    data['givenName'] = givenName;
    data['jobTitle'] = jobTitle;
    data['mail'] = mail;
    data['departmentName'] = departmentName;
    data['phone'] = phone;
    data['photo'] = photo;
    data['isActive'] = isActive;
    data['displayNameErp'] = displayNameErp;
    data['mailNickname'] = mailNickname;
    data['shareURL'] = shareURL;
    data['userAccountControl'] = userAccountControl;
    data['directReports'] = directReports;
    data['hasSub'] = hasSub;
    data['managerData'] = managerData;
    data['subOrdinates'] = subOrdinates;
    data['hiringDate'] = hiringDate;
    data['permissions'] = permissions;
    data['userProfileInfoERP'] = userProfileInfoERP;
    if (userProfileInfoAd != null) {
      data['userProfileInfoAd'] = userProfileInfoAd!.toJson();
    }
    return data;
  }
}

class UserProfileInfoAd {
  String? whenCreated;
  String? company;
  String? mail;
  String? department;
  String? departmentAr;
  String? displayName;
  String? displayNameAr;
  String? givenName;
  String? mailNickname;
  String? phone;
  String? name;
  String? samAccountName;
  String? jobTitle;
  String? jobTitleAr;
  String? photo;
  String? shareURL;
  Manager? manager;
  String? userAccountControl;
  String? directReports;
  bool? hasSub;

  UserProfileInfoAd(
      {this.whenCreated,
        this.company,
        this.mail,
        this.department,
        this.departmentAr,
        this.displayName,
        this.displayNameAr,
        this.givenName,
        this.mailNickname,
        this.phone,
        this.name,
        this.samAccountName,
        this.jobTitle,
        this.jobTitleAr,
        this.photo,
        this.shareURL,
        this.manager,
        this.userAccountControl,
        this.directReports,
        this.hasSub});

  UserProfileInfoAd.fromJson(Map<String, dynamic> json) {
    whenCreated = json['whenCreated'];
    company = json['company'];
    mail = json['mail'];
    department = json['department'];
    departmentAr = json['departmentAr'];
    displayName = json['displayName'];
    displayNameAr = json['displayNameAr'];
    givenName = json['givenName'];
    mailNickname = json['mailNickname'];
    phone = json['phone'];
    name = json['name'];
    samAccountName = json['samAccountName'];
    jobTitle = json['jobTitle'];
    jobTitleAr = json['jobTitleAr'];
    photo = json['photo'];
    shareURL = json['shareURL'];
    manager =
    json['manager'] != null ? Manager.fromJson(json['manager']) : null;
    userAccountControl = json['userAccountControl'];
    directReports = json['directReports'];
    hasSub = json['hasSub'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['whenCreated'] = whenCreated;
    data['company'] = company;
    data['mail'] = mail;
    data['department'] = department;
    data['departmentAr'] = departmentAr;
    data['displayName'] = displayName;
    data['displayNameAr'] = displayNameAr;
    data['givenName'] = givenName;
    data['mailNickname'] = mailNickname;
    data['phone'] = phone;
    data['name'] = name;
    data['samAccountName'] = samAccountName;
    data['jobTitle'] = jobTitle;
    data['jobTitleAr'] = jobTitleAr;
    data['photo'] = photo;
    data['shareURL'] = shareURL;
    if (manager != null) {
      data['manager'] = manager!.toJson();
    }
    data['userAccountControl'] = userAccountControl;
    data['directReports'] = directReports;
    data['hasSub'] = hasSub;
    return data;
  }
}

class Manager {
  String? whenCreated;
  String? company;
  String? mail;
  String? department;
  String? departmentAr;
  String? displayName;
  String? displayNameAr;
  String? givenName;
  String? mailNickname;
  String? phone;
  String? name;
  String? samAccountName;
  String? jobTitle;
  String? jobTitleAr;
  String? photo;
  String? shareURL;
  String? manager;
  String? userAccountControl;
  String? directReports;
  bool? hasSub;

  Manager(
      {this.whenCreated,
        this.company,
        this.mail,
        this.department,
        this.departmentAr,
        this.displayName,
        this.displayNameAr,
        this.givenName,
        this.mailNickname,
        this.phone,
        this.name,
        this.samAccountName,
        this.jobTitle,
        this.jobTitleAr,
        this.photo,
        this.shareURL,
        this.manager,
        this.userAccountControl,
        this.directReports,
        this.hasSub});

  Manager.fromJson(Map<String, dynamic> json) {
    whenCreated = json['whenCreated'];
    company = json['company'];
    mail = json['mail'];
    department = json['department'];
    departmentAr = json['departmentAr'];
    displayName = json['displayName'];
    displayNameAr = json['displayNameAr'];
    givenName = json['givenName'];
    mailNickname = json['mailNickname'];
    phone = json['phone'];
    name = json['name'];
    samAccountName = json['samAccountName'];
    jobTitle = json['jobTitle'];
    jobTitleAr = json['jobTitleAr'];
    photo = json['photo'];
    shareURL = json['shareURL'];
    manager = json['manager'];
    userAccountControl = json['userAccountControl'];
    directReports = json['directReports'];
    hasSub = json['hasSub'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['whenCreated'] = whenCreated;
    data['company'] = company;
    data['mail'] = mail;
    data['department'] = department;
    data['departmentAr'] = departmentAr;
    data['displayName'] = displayName;
    data['displayNameAr'] = displayNameAr;
    data['givenName'] = givenName;
    data['mailNickname'] = mailNickname;
    data['phone'] = phone;
    data['name'] = name;
    data['samAccountName'] = samAccountName;
    data['jobTitle'] = jobTitle;
    data['jobTitleAr'] = jobTitleAr;
    data['photo'] = photo;
    data['shareURL'] = shareURL;
    data['manager'] = manager;
    data['userAccountControl'] = userAccountControl;
    data['directReports'] = directReports;
    data['hasSub'] = hasSub;
    return data;
  }
}
