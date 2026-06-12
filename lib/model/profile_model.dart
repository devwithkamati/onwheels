class ProfileModel {
  bool? status;
  String? message;
  ProfileData? data;

  ProfileModel({this.status, this.message, this.data});

  ProfileModel.fromJson(Map<String, dynamic> json) {
    status = json['Status'];
    message = json['Message'];

    data = json['Data'] != null ? ProfileData.fromJson(json['Data']) : null;
  }
}

class ProfileData {
  int? staffId;
  String? uniqueId;
  String? fullName;
  String? role;
  String? contactNumber;
  String? emailId;
  String? address;
  String? joiningDate;
  String? shiftTime;
  String? licenseNumber;
  int? experienceYears;
  double? salary;
  String? status;
  String? aadhaarImage;
  String? panImage;
  String? profileImage;
  String? createdDate;

  ProfileData.fromJson(Map<String, dynamic> json) {
    staffId = json['staff_id'];
    uniqueId = json['Unique_id'];
    fullName = json['full_name'];
    role = json['role'];
    contactNumber = json['contact_number'];
    emailId = json['email_id'];
    address = json['address'];
    joiningDate = json['joining_date'];
    shiftTime = json['shift_time'];
    licenseNumber = json['license_number'];
    experienceYears = json['experience_years'];
    salary = double.tryParse(json['salary'].toString());
    status = json['status'];
    aadhaarImage = json['aadhaar_image'];
    panImage = json['pan_image'];
    profileImage = json['Profile'];
    createdDate = json['CreatedDate'];
  }
}
