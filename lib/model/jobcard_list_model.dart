class JobCardModel {
  final int id;
  final String customersId;
  final String ownerName;
  final String carNumber;
  final String brand;
  final String model;
  final String fuelType;
  final String color;
  final String manufacturingYear;
  final String chassisNumber;
  final String engineNumber;
  final String insuranceCompany;
  final String insuranceExpiry;
  final String rcExpiry;
  final String odometerKM;

  final String imagePath1;
  final String imagePath2;
  final String imagePath3;
  final String imagePath4;
  final String imagePath5;
  final String imagePath6;
  final String imagePath7;
  final String imagePath8;
  final String imagePath9;
  final String imagePath10;

  final String videoPath;

  final String uniqueId;
  final String createdDate;
  final String status;

  JobCardModel({
    required this.id,
    required this.customersId,
    required this.ownerName,
    required this.carNumber,
    required this.brand,
    required this.model,
    required this.fuelType,
    required this.color,
    required this.manufacturingYear,
    required this.chassisNumber,
    required this.engineNumber,
    required this.insuranceCompany,
    required this.insuranceExpiry,
    required this.rcExpiry,
    required this.odometerKM,
    required this.imagePath1,
    required this.imagePath2,
    required this.imagePath3,
    required this.imagePath4,
    required this.imagePath5,
    required this.imagePath6,
    required this.imagePath7,
    required this.imagePath8,
    required this.imagePath9,
    required this.imagePath10,
    required this.videoPath,
    required this.uniqueId,
    required this.createdDate,
    required this.status,
  });

  factory JobCardModel.fromJson(Map<String, dynamic> json) {
    return JobCardModel(
      id: json["ID"] ?? 0,
      customersId: json["CustomersId"] ?? "",

      ownerName: json["OwnerName"] ?? "",
      carNumber: json["CarNumber"] ?? "",

      brand: json["Brand"] ?? "",
      model: json["Model"] ?? "",
      fuelType: json["FuelType"] ?? "",
      color: json["Color"] ?? "",

      manufacturingYear: json["ManufacturingYear"] ?? "",
      chassisNumber: json["ChassisNumber"] ?? "",
      engineNumber: json["EngineNumber"] ?? "",

      insuranceCompany: json["InsuranceCompany"] ?? "",
      insuranceExpiry: json["InsuranceExpiry"] ?? "",
      rcExpiry: json["RC_Expiry"] ?? "",

      odometerKM: json["OdometerKM"] ?? "",

      imagePath1: json["ImagePath1"] ?? "",
      imagePath2: json["ImagePath2"] ?? "",
      imagePath3: json["ImagePath3"] ?? "",
      imagePath4: json["ImagePath4"] ?? "",
      imagePath5: json["ImagePath5"] ?? "",
      imagePath6: json["ImagePath6"] ?? "",
      imagePath7: json["ImagePath7"] ?? "",
      imagePath8: json["ImagePath8"] ?? "",
      imagePath9: json["ImagePath9"] ?? "",
      imagePath10: json["ImagePath10"] ?? "",

      videoPath: json["VideoPath"] ?? "",

      uniqueId: json["UNIQUEId"] ?? "",
      createdDate: json["CreatedDate"] ?? "",

      status: json["Status"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "ID": id,
      "CustomersId": customersId,
      "OwnerName": ownerName,
      "CarNumber": carNumber,
      "Brand": brand,
      "Model": model,
      "FuelType": fuelType,
      "Color": color,
      "ManufacturingYear": manufacturingYear,
      "ChassisNumber": chassisNumber,
      "EngineNumber": engineNumber,
      "InsuranceCompany": insuranceCompany,
      "InsuranceExpiry": insuranceExpiry,
      "RC_Expiry": rcExpiry,
      "OdometerKM": odometerKM,
      "ImagePath1": imagePath1,
      "ImagePath2": imagePath2,
      "ImagePath3": imagePath3,
      "ImagePath4": imagePath4,
      "ImagePath5": imagePath5,
      "ImagePath6": imagePath6,
      "ImagePath7": imagePath7,
      "ImagePath8": imagePath8,
      "ImagePath9": imagePath9,
      "ImagePath10": imagePath10,
      "VideoPath": videoPath,
      "UNIQUEId": uniqueId,
      "CreatedDate": createdDate,
      "Status": status,
    };
  }
}
