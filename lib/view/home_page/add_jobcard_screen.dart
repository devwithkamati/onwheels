import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../controller/add_jobcard_controller.dart';
import '../../controller/customer_list_controller.dart';
import '../../model/add_jobcard_model.dart';
import '../../model/customer_list_model.dart';
import '../../utils/appColors.dart';

class AddJobCardScreen extends StatefulWidget {
  const AddJobCardScreen({super.key});

  @override
  State<AddJobCardScreen> createState() => _AddJobCardScreenState();
}

class _AddJobCardScreenState extends State<AddJobCardScreen> {
  final AddJobCardController _jobCardCtrl = Get.put(AddJobCardController());
  // ✅ controller class-level variable — parameter pass karne ki zaroorat nahi
  final CustomerListController _custCtrl = Get.put(CustomerListController());
  CustomerData? selectedCustomer;

  final _ownerCtrl = TextEditingController();
  final _carNumberCtrl = TextEditingController();
  final _brandCtrl = TextEditingController();
  final _modelCtrl = TextEditingController();
  final _colorCtrl = TextEditingController();
  final _chassisCtrl = TextEditingController();
  final _engineCtrl = TextEditingController();
  final _insuranceCompanyCtrl = TextEditingController();
  final _odometerCtrl = TextEditingController();

  String? selectedFuel;
  DateTime? manufacturingYear;
  DateTime? insuranceExpiry;
  DateTime? rcExpiry;

  final List<XFile> _images = [];
  XFile? _video;
  final _picker = ImagePicker();

  final List<String> fuelTypes = [
    "Petrol",
    "Diesel",
    "CNG",
    "Electric",
    "Hybrid",
  ];

  // ── Image Picker ──────────────────────────────────────────────────────────
  Future<void> _pickImages() async {
    if (_images.length >= 10) {
      _showSnack("Maximum 10 images allowed", isError: true);
      return;
    }
    final remaining = 10 - _images.length;
    final picked = await _picker.pickMultiImage(imageQuality: 80);
    if (picked.isEmpty) return;
    final toAdd = picked.take(remaining).toList();
    setState(() => _images.addAll(toAdd));
    if (picked.length > remaining)
      _showSnack("Only $remaining more image(s) could be added (max 10)");
  }

  Future<void> _pickSingleImage(ImageSource source) async {
    if (_images.length >= 10) {
      _showSnack("Maximum 10 images allowed", isError: true);
      return;
    }
    final picked = await _picker.pickImage(source: source, imageQuality: 80);
    if (picked != null) setState(() => _images.add(picked));
  }

  void _removeImage(int index) => setState(() => _images.removeAt(index));

  Future<void> _pickVideo(ImageSource source) async {
    final picked = await _picker.pickVideo(
      source: source,
      maxDuration: const Duration(minutes: 5),
    );
    if (picked != null) setState(() => _video = picked);
  }

  void _removeVideo() => setState(() => _video = null);

  Future<void> _pickDate({required Function(DateTime) onSelect}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (picked != null) onSelect(picked);
  }

  void _showSnack(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? AppColors.error : AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  // ── Customer Dropdown ─────────────────────────────────────────────────────
  Widget _customerDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Customer",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.secondary,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: _showCustomerSearchSheet, // ✅ no parameter needed
          borderRadius: BorderRadius.circular(14),
          child: Container(
            height: 54,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: selectedCustomer != null
                    ? AppColors.primary
                    : AppColors.border,
                width: selectedCustomer != null ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.person_rounded,
                  color: AppColors.primary,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: selectedCustomer == null
                      ? const Text(
                          "Select Customer",
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              selectedCustomer!.customerName ?? "",
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            // if (selectedCustomer!.mobileNumber != null)
                            //   Text(
                            //     selectedCustomer!.mobileNumber!,
                            //     style: const TextStyle(
                            //       color: AppColors.textSecondary,
                            //       fontSize: 11,
                            //     ),
                            //   ),
                          ],
                        ),
                ),
                if (selectedCustomer != null)
                  GestureDetector(
                    onTap: () => setState(() => selectedCustomer = null),
                    child: const Icon(
                      Icons.cancel_rounded,
                      color: AppColors.textSecondary,
                      size: 18,
                    ),
                  )
                else
                  const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: AppColors.textSecondary,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ✅ No parameter — directly uses class-level _custCtrl
  void _showCustomerSearchSheet() {
    _custCtrl.searchController.clear();
    _custCtrl.searchCustomer("");

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.75,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (_, scrollController) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Handle
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Title
                const Text(
                  "Select Customer",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.secondary,
                  ),
                ),
                const SizedBox(height: 14),

                // Search Field
                TextField(
                  controller: _custCtrl.searchController,
                  //onChanged: _custCtrl.searchCustomer,
                  onChanged: (value) {
                    _custCtrl.searchCustomer(value);
                    setState(() {});
                  },
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: "Search by name",
                    hintStyle: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    suffixIcon: _custCtrl.searchController.text.isNotEmpty
                        ? GestureDetector(
                            onTap: () {
                              _custCtrl.searchController.clear();
                              _custCtrl.searchCustomer("");
                              setState(() {});
                            },
                            child: const Icon(Icons.close_rounded),
                          )
                        : const SizedBox.shrink(),
                    filled: true,
                    fillColor: AppColors.background,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(
                        color: AppColors.primary,
                        width: 2,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // List
                Expanded(
                  child: Obx(() {
                    if (_custCtrl.isLoading.value) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      );
                    }

                    final list = _custCtrl.filteredCustomerList;

                    if (list.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.person_search_rounded,
                              size: 52,
                              color: AppColors.textSecondary.withOpacity(.4),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              "No customer found",
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.separated(
                      controller: scrollController,
                      itemCount: list.length,
                      separatorBuilder: (_, __) =>
                          const Divider(height: 1, color: AppColors.border),
                      itemBuilder: (_, i) {
                        final customer = list[i];
                        final isSelected = selectedCustomer?.id == customer.id;

                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 4,
                          ),
                          leading: CircleAvatar(
                            radius: 22,
                            backgroundColor: AppColors.primary.withOpacity(.12),
                            child: Text(
                              (customer.customerName ?? "?")
                                  .substring(0, 1)
                                  .toUpperCase(),
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          title: Text(
                            customer.customerName ?? "",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.textPrimary,
                            ),
                          ),
                          // subtitle: customer.mobileNumber != null
                          //     ? Text(
                          //         customer.mobileNumber!,
                          //         style: const TextStyle(
                          //           fontSize: 12,
                          //           color: AppColors.textSecondary,
                          //         ),
                          //       )
                          //     : null,
                          trailing: isSelected
                              ? const Icon(
                                  Icons.check_circle_rounded,
                                  color: AppColors.primary,
                                  size: 22,
                                )
                              : null,
                          onTap: () {
                            setState(() => selectedCustomer = customer);
                            Navigator.pop(context);
                          },
                        );
                      },
                    );
                  }),
                ),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── Sheet Option ──────────────────────────────────────────────────────────
  Widget _sheetOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.primary, size: 22),
            ),
            const SizedBox(width: 14),
            Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showImageSourceSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Add Images",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.secondary,
                ),
              ),
              const SizedBox(height: 16),
              _sheetOption(
                icon: Icons.photo_library_rounded,
                label: "Choose from Gallery (multiple)",
                onTap: () {
                  Navigator.pop(context);
                  _pickImages();
                },
              ),
              const SizedBox(height: 12),
              _sheetOption(
                icon: Icons.camera_alt_rounded,
                label: "Take a Photo",
                onTap: () {
                  Navigator.pop(context);
                  _pickSingleImage(ImageSource.camera);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showVideoSourceSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Add Video",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.secondary,
                ),
              ),
              const SizedBox(height: 16),
              _sheetOption(
                icon: Icons.video_library_rounded,
                label: "Choose from Gallery",
                onTap: () {
                  Navigator.pop(context);
                  _pickVideo(ImageSource.gallery);
                },
              ),
              const SizedBox(height: 12),
              _sheetOption(
                icon: Icons.videocam_rounded,
                label: "Record Video",
                onTap: () {
                  Navigator.pop(context);
                  _pickVideo(ImageSource.camera);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Reusable Widgets ──────────────────────────────────────────────────────
  Widget _sectionTitle(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 22,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.secondary,
          ),
        ),
      ],
    );
  }

  Widget _customField(
    String title,
    TextEditingController controller, {
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
    String? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.secondary,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint ?? "Enter $title",
            hintStyle: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
            prefixIcon: icon != null
                ? Icon(icon, color: AppColors.primary, size: 20)
                : null,
            filled: true,
            fillColor: AppColors.background,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _fuelDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Fuel Type",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.secondary,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: selectedFuel,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.background,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
          hint: const Text(
            "Select Fuel Type",
            style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
          ),
          items: fuelTypes
              .map((f) => DropdownMenuItem(value: f, child: Text(f)))
              .toList(),
          onChanged: (v) => setState(() => selectedFuel = v),
        ),
      ],
    );
  }

  Widget _dateField({
    required String title,
    required String hint,
    required DateTime? value,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.secondary,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            height: 54,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_month_rounded,
                  color: AppColors.primary,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    value == null
                        ? hint
                        : "${value.day.toString().padLeft(2, '0')}/"
                              "${value.month.toString().padLeft(2, '0')}/"
                              "${value.year}",
                    style: TextStyle(
                      color: value == null
                          ? AppColors.textSecondary
                          : AppColors.textPrimary,
                      fontSize: 14,
                    ),
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPremiumCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }

  // ── Image Grid ────────────────────────────────────────────────────────────
  Widget _imageGrid() {
    return _buildPremiumCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _sectionTitle("Vehicle Images"),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color:
                      (_images.length >= 10
                              ? AppColors.error
                              : AppColors.primary)
                          .withOpacity(.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "${_images.length}/10",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _images.length >= 10
                        ? AppColors.error
                        : AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: _images.length < 10
                ? _images.length + 1
                : _images.length,
            itemBuilder: (_, i) {
              if (i == _images.length) {
                return GestureDetector(
                  onTap: _showImageSourceSheet,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppColors.primary.withOpacity(.4),
                        style: BorderStyle.solid,
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 38,
                          width: 38,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(.12),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.add_photo_alternate_rounded,
                            color: AppColors.primary,
                            size: 20,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "Add Photo",
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
              return Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.file(
                      File(_images[i].path),
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: GestureDetector(
                      onTap: () => _removeImage(i),
                      child: Container(
                        height: 24,
                        width: 24,
                        decoration: const BoxDecoration(
                          color: AppColors.error,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          if (_images.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                "Tap to add up to 10 vehicle photos",
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary.withOpacity(.7),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ── Video Card ────────────────────────────────────────────────────────────
  Widget _videoCard() {
    return _buildPremiumCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Vehicle Video"),
          const SizedBox(height: 16),
          if (_video == null)
            GestureDetector(
              onTap: _showVideoSourceSheet,
              child: Container(
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(.4),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 52,
                      width: 52,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(.12),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.videocam_rounded,
                        color: AppColors.primary,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Upload Video",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.secondary,
                            fontSize: 15,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Gallery or Record (max 5 min)",
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.success.withOpacity(.3)),
              ),
              child: Row(
                children: [
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: AppColors.success.withOpacity(.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.success,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Video Selected",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.success,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _video!.name,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: _removeVideo,
                    child: Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        color: AppColors.error.withOpacity(.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.delete_rounded,
                        color: AppColors.error,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: MediaQuery.of(context).padding.top + 16,
              bottom: 24,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.primary, AppColors.secondary],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(35),
                bottomRight: Radius.circular(35),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    height: 46,
                    width: 46,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.15),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Add Job Card",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Fill vehicle & customer info",
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 52,
                  width: 52,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.15),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.car_repair_rounded,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          // Form
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 40),
              child: Column(
                children: [
                  // Customer Details
                  _buildPremiumCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sectionTitle("Customer Details"),
                        const SizedBox(height: 16),
                        _customerDropdown(), // ✅ searchable dropdown
                        const SizedBox(height: 15),
                        _customField(
                          "Owner Name",
                          _ownerCtrl,
                          icon: Icons.badge_rounded,
                        ),
                        const SizedBox(height: 15),
                        _customField(
                          "Car Number",
                          _carNumberCtrl,
                          icon: Icons.pin_rounded,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Vehicle Details
                  _buildPremiumCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sectionTitle("Vehicle Details"),
                        const SizedBox(height: 16),
                        _customField(
                          "Brand",
                          _brandCtrl,
                          icon: Icons.directions_car_rounded,
                        ),
                        const SizedBox(height: 15),
                        _customField(
                          "Model",
                          _modelCtrl,
                          icon: Icons.car_crash_rounded,
                        ),
                        const SizedBox(height: 15),
                        _fuelDropdown(),
                        const SizedBox(height: 15),
                        _customField(
                          "Color",
                          _colorCtrl,
                          icon: Icons.color_lens_rounded,
                        ),
                        const SizedBox(height: 15),
                        _dateField(
                          title: "Manufacturing Year",
                          hint: "Select Manufacturing Year",
                          value: manufacturingYear,
                          onTap: () => _pickDate(
                            onSelect: (d) =>
                                setState(() => manufacturingYear = d),
                          ),
                        ),
                        const SizedBox(height: 15),
                        _customField(
                          "Chassis Number",
                          _chassisCtrl,
                          icon: Icons.confirmation_number_rounded,
                        ),
                        const SizedBox(height: 15),
                        _customField(
                          "Engine Number",
                          _engineCtrl,
                          icon: Icons.settings_rounded,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Insurance Details
                  _buildPremiumCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sectionTitle("Insurance Details"),
                        const SizedBox(height: 16),
                        _customField(
                          "Insurance Company",
                          _insuranceCompanyCtrl,
                          icon: Icons.security_rounded,
                        ),
                        const SizedBox(height: 15),
                        _dateField(
                          title: "Insurance Expiry",
                          hint: "Select Insurance Expiry",
                          value: insuranceExpiry,
                          onTap: () => _pickDate(
                            onSelect: (d) =>
                                setState(() => insuranceExpiry = d),
                          ),
                        ),
                        const SizedBox(height: 15),
                        _dateField(
                          title: "RC Expiry",
                          hint: "Select RC Expiry",
                          value: rcExpiry,
                          onTap: () => _pickDate(
                            onSelect: (d) => setState(() => rcExpiry = d),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Odometer
                  _buildPremiumCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sectionTitle("Odometer"),
                        const SizedBox(height: 16),
                        _customField(
                          "Odometer KM",
                          _odometerCtrl,
                          icon: Icons.speed_rounded,
                          keyboardType: TextInputType.number,
                          hint: "e.g. 45000",
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  _imageGrid(),
                  const SizedBox(height: 16),

                  _videoCard(),
                  const SizedBox(height: 30),

                  // Submit
                  // SizedBox(
                  //   width: double.infinity,
                  //   height: 58,
                  //   child: ElevatedButton(
                  //     style: ElevatedButton.styleFrom(
                  //       elevation: 0,
                  //       backgroundColor: AppColors.primary,
                  //       shape: RoundedRectangleBorder(
                  //         borderRadius: BorderRadius.circular(16),
                  //       ),
                  //     ),
                  //     onPressed: () =>
                  //         _showSnack("Job card saved successfully!"),
                  //     child: const Row(
                  //       mainAxisAlignment: MainAxisAlignment.center,
                  //       children: [
                  //         Icon(
                  //           Icons.check_circle_rounded,
                  //           color: Colors.white,
                  //           size: 22,
                  //         ),
                  //         SizedBox(width: 10),
                  //         Text(
                  //           "ADD JOB CARD",
                  //           style: TextStyle(
                  //             fontSize: 17,
                  //             fontWeight: FontWeight.bold,
                  //             color: Colors.white,
                  //             letterSpacing: 1.2,
                  //           ),
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // ),
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: Obx(
                      () => ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),

                        onPressed: _jobCardCtrl.isLoading.value
                            ? null
                            : () async {
                                if (selectedCustomer == null) {
                                  _showSnack(
                                    "Please Select Customer",
                                    isError: true,
                                  );
                                  return;
                                }

                                await _jobCardCtrl.submitJobCard(
                                  model: AddJobCardModel(
                                    // customerId: selectedCustomer!.uniqueId
                                    //     .toString(),
                                    // customerId: LocalStorage.uniqueId,
                                    customerId:
                                        selectedCustomer?.customersId ?? "",
                                    ownerName: _ownerCtrl.text.trim(),

                                    carNumber: _carNumberCtrl.text.trim(),

                                    brand: _brandCtrl.text.trim(),

                                    model: _modelCtrl.text.trim(),

                                    fuelType: selectedFuel ?? "",

                                    color: _colorCtrl.text.trim(),

                                    manufacturingYear:
                                        manufacturingYear?.year.toString() ??
                                        "",

                                    chassisNumber: _chassisCtrl.text.trim(),

                                    engineNumber: _engineCtrl.text.trim(),

                                    insuranceCompany: _insuranceCompanyCtrl.text
                                        .trim(),

                                    insuranceExpiry:
                                        insuranceExpiry
                                            ?.toString()
                                            .split(" ")
                                            .first ??
                                        "",

                                    rcExpiry:
                                        rcExpiry?.toString().split(" ").first ??
                                        "",

                                    odometerKM: _odometerCtrl.text.trim(),
                                  ),

                                  images: _images,
                                  video: _video,
                                );
                              },

                        child: _jobCardCtrl.isLoading.value
                            ? const SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.check_circle_rounded,
                                    color: Colors.white,
                                    size: 22,
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    "ADD JOB CARD",
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _ownerCtrl.dispose();
    _carNumberCtrl.dispose();
    _brandCtrl.dispose();
    _modelCtrl.dispose();
    _colorCtrl.dispose();
    _chassisCtrl.dispose();
    _engineCtrl.dispose();
    _insuranceCompanyCtrl.dispose();
    _odometerCtrl.dispose();
    super.dispose();
  }
}
