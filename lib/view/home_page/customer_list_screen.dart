import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/customer_list_controller.dart';
import '../../utils/appColors.dart';

class CustomerListScreen extends StatelessWidget {
  CustomerListScreen({super.key});

  final CustomerListController controller = Get.put(CustomerListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.primary, AppColors.secondary],
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(25),
            ),
          ),
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: false,
            leading: Padding(
              padding: const EdgeInsets.only(left: 12),
              child: InkWell(
                onTap: () => Get.back(),
                borderRadius: BorderRadius.circular(12),
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),

            title: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.groups_rounded, color: Colors.white),
                ),

                const SizedBox(width: 12),

                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Customer List",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "Manage Customers",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),

            actions: [
              IconButton(
                onPressed: () {
                  controller.getCustomerList();
                },
                icon: const Icon(Icons.refresh_rounded, color: Colors.white),
              ),

              const SizedBox(width: 10),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          /// Search Box
          Container(
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(.05), blurRadius: 10),
              ],
            ),
            child: TextField(
              controller: controller.searchController,
              onChanged: controller.searchCustomer,
              decoration: InputDecoration(
                hintText: "Search by Name or Mobile Number",
                prefixIcon: const Icon(Icons.search, color: AppColors.primary),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    controller.searchController.clear();
                    controller.searchCustomer("");
                  },
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 15,
                ),
              ),
            ),
          ),

          /// Customer List
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.filteredCustomerList.isEmpty) {
                return const Center(
                  child: Text(
                    "No Customer Found",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: controller.getCustomerList,
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: controller.filteredCustomerList.length,
                  itemBuilder: (context, index) {
                    final customer = controller.filteredCustomerList[index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 25,
                                backgroundColor: AppColors.primary.withOpacity(
                                  .1,
                                ),
                                child: const Icon(
                                  Icons.person,
                                  color: AppColors.primary,
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      customer.customerName ?? "N/A",
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      customer.mobileNumber ?? "",
                                      style: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: customer.status == "Active"
                                      ? Colors.green.withOpacity(.1)
                                      : Colors.red.withOpacity(.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  customer.status ?? "Unknown",
                                  style: TextStyle(
                                    color: customer.status == "Active"
                                        ? Colors.green
                                        : Colors.red,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const Divider(height: 25),

                          _infoRow(
                            Icons.badge,
                            "Customer ID",
                            customer.customersId ?? "-",
                          ),

                          _infoRow(
                            Icons.groups,
                            "Type",
                            customer.customerType ?? "-",
                          ),

                          _infoRow(
                            Icons.location_city,
                            "City",
                            customer.city ?? "-",
                          ),

                          _infoRow(Icons.map, "State", customer.state ?? "-"),

                          _infoRow(
                            Icons.email_outlined,
                            "Email",
                            customer.emailID ?? "-",
                          ),

                          _infoRow(
                            Icons.chat,
                            "WhatsApp",
                            customer.whatsAppNo ?? "-",
                          ),

                          _infoRow(
                            Icons.directions_car,
                            "Vehicle No",
                            customer.vehicleNo ?? "-",
                          ),

                          _infoRow(
                            Icons.car_repair,
                            "Brand",
                            customer.brand ?? "-",
                          ),

                          _infoRow(
                            Icons.currency_rupee,
                            "Outstanding",
                            customer.outstanding?.toString() ?? "0",
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.primary),

          const SizedBox(width: 8),

          Text(
            "$title : ",
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),

          Expanded(child: Text(value, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}
