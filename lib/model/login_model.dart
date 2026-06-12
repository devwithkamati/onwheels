class LoginModel {
  bool? status;
  String? message;
  UserData? data;

  LoginModel({this.status, this.message, this.data});

  LoginModel.fromJson(Map<String, dynamic> json) {
    status = json['Status'];
    message = json['Message'];
    data = json['Data'] != null ? UserData.fromJson(json['Data']) : null;
  }
}

class UserData {
  String? uniqueId;
  String? fullName;
  String? role;
  String? contactNumber;
  String? emailId;
  String? userStatus;

  UserData.fromJson(Map<String, dynamic> json) {
    uniqueId = json['Unique_id'];
    fullName = json['full_name'];
    role = json['role'];
    contactNumber = json['contact_number'];
    emailId = json['email_id'];
    userStatus = json['status'];
  }
}
