import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/add_customer_controller.dart';
import '../../utils/appColors.dart';

class AddCustomerScreen extends StatelessWidget {
  AddCustomerScreen({super.key});

  final CustomerController controller = Get.put(CustomerController());

  final RxString selectedCustomerType = "Individual".obs;

  final List<String> customerTypes = [
    "Individual",
    "Corporate",
    "Insurance Customer",
    "Dealer",
    "VIP Customer",
  ];
  RxString status = "Active".obs;
  final List<String> statusList = [
    "Active",
    "Blacklisted",
    "Insurance Customer",
    "Add Customer",
  ];
  final RxString selectedState = "Uttar Pradesh".obs;
  final List<String> states = [
    "Andaman and Nicobar Islands",
    "Andhra Pradesh",
    "Arunachal Pradesh",
    "Assam",
    "Bihar",
    "Chandigarh",
    "Chhattisgarh",
    "Dadra and Nagar Haveli and Daman and Diu",
    "Delhi",
    "Goa",
    "Gujarat",
    "Haryana",
    "Himachal Pradesh",
    "Jammu and Kashmir",
    "Jharkhand",
    "Karnataka",
    "Kerala",
    "Ladakh",
    "Lakshadweep",
    "Madhya Pradesh",
    "Maharashtra",
    "Manipur",
    "Meghalaya",
    "Mizoram",
    "Nagaland",
    "Odisha",
    "Puducherry",
    "Punjab",
    "Rajasthan",
    "Sikkim",
    "Tamil Nadu",
    "Telangana",
    "Tripura",
    "Uttar Pradesh",
    "Uttarakhand",
    "West Bengal",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SingleChildScrollView(
        child: Column(
          children: [
            /// HEADER
            Container(
              height: 280,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
              ),

              child: SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        const SizedBox(width: 15),

                        InkWell(
                          onTap: () => Get.back(),
                          child: Container(
                            height: 45,
                            width: 45,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(.15),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.arrow_back_ios_new,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Container(
                      height: 75,
                      width: 75,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.15),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const Icon(
                        Icons.person_add_alt_1,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      "Add Customer",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Text(
                      "Register New Customer",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _sectionTitle("Personal Details", Icons.person),

                  customField(
                    controller.customerNameController,
                    "Customer Name",
                    Icons.person_outline,
                  ),

                  customField(
                    controller.mobileController,
                    "Mobile Number",
                    Icons.phone,
                    TextInputType.phone,
                  ),

                  customField(
                    controller.alternateController,
                    "Alternate Number",
                    Icons.phone_android,
                    TextInputType.phone,
                  ),

                  customField(
                    controller.whatsappController,
                    "WhatsApp Number",
                    Icons.chat,
                    TextInputType.phone,
                  ),

                  customField(
                    controller.emailController,
                    "Email Address",
                    Icons.email_outlined,
                    TextInputType.emailAddress,
                  ),

                  /// CUSTOMER TYPE
                  Obx(
                    () => dropdownCard(
                      value: controller.customerType.value,
                      label: "Customer Type",
                      icon: Icons.groups_outlined,
                      items: customerTypes,
                      onChanged: (v) {
                        controller.customerType.value = v!;
                      },
                    ),
                  ),

                  /// Status
                  Obx(
                    () => dropdownCard(
                      value: controller.status.value,
                      label: "Status",
                      icon: Icons.verified_user_outlined,
                      items: statusList,
                      onChanged: (v) {
                        controller.status.value = v!;
                      },
                    ),
                  ),

                  const SizedBox(height: 15),

                  _sectionTitle("Address Details", Icons.location_on),

                  customField(
                    controller.addressController,
                    "Address",
                    Icons.home_outlined,
                  ),

                  customField(
                    controller.cityController,
                    "City",
                    Icons.location_city,
                  ),

                  Obx(
                    () => dropdownCard(
                      value: controller.selectedState.value,
                      label: "Select State",
                      icon: Icons.map_outlined,
                      items: states,
                      onChanged: (v) {
                        controller.selectedState.value = v!;
                      },
                    ),
                  ),
                  const SizedBox(height: 25),

                  /// SAVE BUTTON
                  Container(
                    width: double.infinity,
                    height: 58,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.primary, AppColors.secondary],
                      ),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Obx(
                      () => ElevatedButton(
                        onPressed: controller.isLoading.value
                            ? null
                            : controller.addCustomer,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                        ),
                        child: controller.isLoading.value
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text(
                                "Save Customer",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget customField(
    TextEditingController controller,
    String hint,
    IconData icon, [
    TextInputType? keyboardType,
  ]) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          prefixIcon: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 18,
          ),
        ),
      ),
    );
  }

  Widget dropdownCard({
    required String value,
    required String label,
    required List<String> items,
    required IconData icon,
    required Function(String?) onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          border: InputBorder.none,
          labelText: label,
          prefixIcon: Icon(icon, color: AppColors.primary),
        ),
        isExpanded: true,
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }

  Widget _sectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 5),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.secondary,
            ),
          ),
        ],
      ),
    );
  }
}
