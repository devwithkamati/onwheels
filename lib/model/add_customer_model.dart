class AddCustomerRequest {
  String customerName;
  String mobileNumber;
  String alternateNumber;
  String address;
  String city;
  String state;
  String customerType;
  String emailID;
  String whatsAppNo;
  String vehicleNo;
  String brand;
  String outstanding;
  String status;
  String lastVisit;
  String uniqueId;

  AddCustomerRequest({
    required this.customerName,
    required this.mobileNumber,
    required this.alternateNumber,
    required this.address,
    required this.city,
    required this.state,
    required this.customerType,
    required this.emailID,
    required this.whatsAppNo,
    required this.vehicleNo,
    required this.brand,
    required this.outstanding,
    required this.status,
    required this.lastVisit,
    required this.uniqueId,
  });

  Map<String, String> toMap() {
    return {
      "CustomerName": customerName,
      "MobileNumber": mobileNumber,
      "AlternateNumber": alternateNumber,
      "Address": address,
      "City": city,
      "State": state,
      "CustomerType": customerType,
      "EmailID": emailID,
      "WhatsAppNo": whatsAppNo,
      "VehicleNo": vehicleNo,
      "Brand": brand,
      "Outstanding": outstanding,
      "Status": status,
      "LastVisit": lastVisit,
      "UNIQUEId": uniqueId,
    };
  }
}
