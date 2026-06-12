class ApiUrls {
  static const String baseUrl = "https://oonwheels.in/api";

  static const String login = "$baseUrl/StaffLogin/LoginStaff";

  static String getProfile(String companyCode, String uniqueId) {
    return "$baseUrl/Profile/GetProfile/$companyCode?Unique_id=$uniqueId";
  }

  static const String addCustomer = "$baseUrl/Customer/AddCustomer";
  static const String customerList = "$baseUrl/Customer/CustomerList";
  static const String addJobCard = "${baseUrl}JobCard/AddJobCard";
  static const String jobCardList = "$baseUrl/JobCard/JobCardList";
  static const String changePassword =
      "$baseUrl/ChangePassword/ChangeStaffPassword";
}
