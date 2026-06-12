class CustomerListModel {
  bool? status;
  String? message;
  List<CustomerData>? data;

  CustomerListModel({this.status, this.message, this.data});

  factory CustomerListModel.fromJson(Map<String, dynamic> json) {
    return CustomerListModel(
      status: json['Status'],
      message: json['Message'],
      data: (json['Data'] as List?)
          ?.map((e) => CustomerData.fromJson(e))
          .toList(),
    );
  }
}

class CustomerData {
  int? id;
  String? customerName;
  String? mobileNumber;
  String? alternateNumber;
  String? address;
  String? city;
  String? state;
  String? customerType;
  String? emailID;
  String? whatsAppNo;
  String? vehicleNo;
  String? brand;
  String? lastVisit;
  double? outstanding;
  String? status;
  String? uniqueId;
  String? createDate;
  String? customersId;

  CustomerData({
    this.id,
    this.customerName,
    this.mobileNumber,
    this.alternateNumber,
    this.address,
    this.city,
    this.state,
    this.customerType,
    this.emailID,
    this.whatsAppNo,
    this.vehicleNo,
    this.brand,
    this.lastVisit,
    this.outstanding,
    this.status,
    this.uniqueId,
    this.createDate,
    this.customersId,
  });

  factory CustomerData.fromJson(Map<String, dynamic> json) {
    return CustomerData(
      id: json["ID"],
      customerName: json["CustomerName"],
      mobileNumber: json["MobileNumber"],
      alternateNumber: json["AlternateNumber"],
      address: json["Address"],
      city: json["City"],
      state: json["State"],
      customerType: json["CustomerType"],
      emailID: json["EmailID"],
      whatsAppNo: json["WhatsAppNo"],
      vehicleNo: json["VehicleNo"],
      brand: json["Brand"],
      lastVisit: json["LastVisit"],
      outstanding: json["Outstanding"]?.toDouble(),
      status: json["Status"],
      uniqueId: json["UNIQUEId"],
      createDate: json["CreateDate"],
      customersId: json["CustomersId"],
    );
  }
}
