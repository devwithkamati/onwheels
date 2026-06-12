class AddJobCardModel {
  final String customerId;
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

  AddJobCardModel({
    required this.customerId,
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
  });

  Map<String, dynamic> toJson() {
    return {
      "CustomersId": customerId,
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
    };
  }
}
