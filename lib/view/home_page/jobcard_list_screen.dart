import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../controller/jobcard_list_controller.dart';
import '../../model/jobcard_list_model.dart';
import '../../utils/appColors.dart';

// ─── Change your base URL here ────────────────────────────────────────────────
const String kImageBaseUrl = "https://oonwheels.in/";
// ─────────────────────────────────────────────────────────────────────────────

String _fullUrl(String path) {
  if (path.isEmpty) return '';

  if (path.startsWith('http')) {
    return path;
  }

  path = path.replaceAll('~/', '');

  return 'https://oonwheels.in/$path';
}

// ═══════════════════════════════════════════════════════════════════
//  JOB CARD LIST SCREEN
// ═══════════════════════════════════════════════════════════════════
class JobCardScreen extends StatelessWidget {
  JobCardScreen({super.key});
  final JobCardController controller = Get.put(JobCardController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      body: Column(
        children: [
          // ── Premium Header ───────────────────────────────────────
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
                colors: [AppColors.secondary, AppColors.primary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: Row(
              children: [
                InkWell(
                  onTap: () => Get.back(),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    height: 44,
                    width: 44,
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
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Job Card Management",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        "View & manage all job cards",
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.15),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.car_repair_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),

          // ── Search Bar ───────────────────────────────────────────
          Container(
            margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.05),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: TextField(
              onChanged: (v) => controller.searchText.value = v,
              decoration: InputDecoration(
                hintText: "Search owner, car number, job ID...",
                hintStyle: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: AppColors.primary,
                ),
                suffixIcon: Obx(
                  () => controller.searchText.value.isNotEmpty
                      ? IconButton(
                          onPressed: () => controller.searchText.value = "",
                          icon: const Icon(
                            Icons.close_rounded,
                            color: AppColors.textSecondary,
                            size: 20,
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // ── List ─────────────────────────────────────────────────
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                );
              }
              final jobs = controller.filteredJobCards;
              if (jobs.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.car_repair_outlined,
                          size: 44,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        "No Job Cards Found",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: AppColors.secondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "Try a different search keyword",
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                );
              }
              return RefreshIndicator(
                color: AppColors.primary,
                onRefresh: controller.getJobCardList,
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: jobs.length,
                  itemBuilder: (context, index) =>
                      _JobCardTile(job: jobs[index]),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

// ── Job Card List Tile ────────────────────────────────────────────
class _JobCardTile extends StatelessWidget {
  final JobCardModel job;
  const _JobCardTile({required this.job});

  Color get _statusColor {
    final s = job.status.toLowerCase();
    if (s.contains("approved") || s.contains("complete"))
      return AppColors.success;
    if (s.contains("pending")) return AppColors.warning;
    if (s.contains("cancel")) return AppColors.error;
    return AppColors.primary;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.to(() => JobCardDetailScreen(job: job)),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                height: 58,
                width: 58,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.accent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.directions_car_filled,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job.ownerName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: AppColors.secondary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(
                          Icons.directions_car_rounded,
                          size: 13,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          job.carNumber,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.confirmation_number_rounded,
                          size: 13,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            "ID #${job.id}  •  ${job.brand} ${job.model}",
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: _statusColor.withOpacity(.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      job.status,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: _statusColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: 28,
                    width: 28,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════
//  JOB CARD DETAIL SCREEN  — StatefulWidget (required for context in methods)
// ═══════════════════════════════════════════════════════════════════
class JobCardDetailScreen extends StatefulWidget {
  final JobCardModel job;
  const JobCardDetailScreen({super.key, required this.job});

  @override
  State<JobCardDetailScreen> createState() => _JobCardDetailScreenState();
}

class _JobCardDetailScreenState extends State<JobCardDetailScreen> {
  JobCardModel get job => widget.job;

  List<String> get _images => [
    job.imagePath1,
    job.imagePath2,
    job.imagePath3,
    job.imagePath4,
    job.imagePath5,
    job.imagePath6,
    job.imagePath7,
    job.imagePath8,
    job.imagePath9,
    job.imagePath10,
  ].where((p) => p.isNotEmpty).toList();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      body: Column(
        children: [
          // ── Header ──────────────────────────────────────────────
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: MediaQuery.of(context).padding.top + 16,
              bottom: 28,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.secondary, AppColors.primary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () => Get.back(),
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        height: 44,
                        width: 44,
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
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Text(
                        "Job Card Details",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(.4),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        job.status,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Container(
                      height: 56,
                      width: 56,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.directions_car_filled,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            job.ownerName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              _headerChip(job.carNumber, Icons.pin_rounded),
                              const SizedBox(width: 8),
                              _headerChip(
                                "ID #${job.id}",
                                Icons.confirmation_number_rounded,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ── Scrollable Content ───────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
              child: Column(
                children: [
                  _detailCard(
                    title: "Vehicle Details",
                    icon: Icons.directions_car_rounded,
                    rows: [
                      _DetailRow(
                        "Brand",
                        job.brand,
                        Icons.branding_watermark_rounded,
                      ),
                      _DetailRow("Model", job.model, Icons.car_repair_rounded),
                      _DetailRow(
                        "Fuel Type",
                        job.fuelType,
                        Icons.local_gas_station_rounded,
                      ),
                      _DetailRow("Color", job.color, Icons.color_lens_rounded),
                      _DetailRow(
                        "Manufacturing Year",
                        job.manufacturingYear,
                        Icons.calendar_today_rounded,
                      ),
                      _DetailRow(
                        "Chassis Number",
                        job.chassisNumber,
                        Icons.confirmation_number_rounded,
                      ),
                      _DetailRow(
                        "Engine Number",
                        job.engineNumber,
                        Icons.settings_rounded,
                      ),
                      _DetailRow(
                        "Odometer KM",
                        job.odometerKM.isNotEmpty ? "${job.odometerKM} km" : "",
                        Icons.speed_rounded,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  _detailCard(
                    title: "Insurance Details",
                    icon: Icons.security_rounded,
                    rows: [
                      _DetailRow(
                        "Insurance Company",
                        job.insuranceCompany,
                        Icons.business_rounded,
                      ),
                      _DetailRow(
                        "Insurance Expiry",
                        job.insuranceExpiry,
                        Icons.event_rounded,
                      ),
                      _DetailRow(
                        "RC Expiry",
                        job.rcExpiry,
                        Icons.event_available_rounded,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  _detailCard(
                    title: "Job Card Info",
                    icon: Icons.info_rounded,
                    rows: [
                      _DetailRow(
                        "Created Date",
                        job.createdDate,
                        Icons.calendar_month_rounded,
                      ),
                      _DetailRow(
                        "Unique ID",
                        job.uniqueId,
                        Icons.fingerprint_rounded,
                      ),
                      _DetailRow(
                        "Customer ID",
                        job.customersId,
                        Icons.person_pin_rounded,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  if (_images.isNotEmpty) ...[
                    _imagesCard(),
                    const SizedBox(height: 16),
                  ],
                  if (job.videoPath.isNotEmpty) ...[
                    _videoCard(),
                    const SizedBox(height: 16),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Header Chip ───────────────────────────────────────────────────
  Widget _headerChip(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 12),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ── Detail Card ───────────────────────────────────────────────────
  Widget _detailCard({
    required String title,
    required IconData icon,
    required List<_DetailRow> rows,
  }) {
    final visible = rows.where((r) => r.value.isNotEmpty).toList();
    if (visible.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.05),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(22),
              ),
            ),
            child: Row(
              children: [
                Container(
                  height: 36,
                  width: 36,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: AppColors.primary, size: 18),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.secondary,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 16),
            child: Column(
              children: List.generate(visible.length, (i) {
                final row = visible[i];
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        children: [
                          Icon(
                            row.icon,
                            size: 18,
                            color: AppColors.primary.withOpacity(.7),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  row.label,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  row.value,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: AppColors.textPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (i < visible.length - 1)
                      const Divider(height: 1, color: AppColors.border),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  // ── Images Card ───────────────────────────────────────────────────
  Widget _imagesCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.05),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(22),
              ),
            ),
            child: Row(
              children: [
                Container(
                  height: 36,
                  width: 36,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.photo_library_rounded,
                    color: AppColors.primary,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  "Vehicle Images",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.secondary,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "${_images.length} Photos",
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Grid
          Padding(
            padding: const EdgeInsets.all(14),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: _images.length,
              itemBuilder: (_, i) {
                final url = _fullUrl(_images[i]);
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => _ImageViewerScreen(
                        urls: _images.map(_fullUrl).toList(),
                        initialIndex: i,
                      ),
                    ),
                  ),
                  child: Hero(
                    tag: 'img_$i',
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            url,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: AppColors.background,
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.broken_image_rounded,
                                    color: AppColors.textSecondary,
                                    size: 28,
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    "No Image",
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            loadingBuilder: (_, child, progress) =>
                                progress == null
                                ? child
                                : Container(
                                    color: AppColors.background,
                                    child: const Center(
                                      child: CircularProgressIndicator(
                                        color: AppColors.primary,
                                        strokeWidth: 2,
                                      ),
                                    ),
                                  ),
                          ),
                          Positioned(
                            bottom: 4,
                            right: 4,
                            child: Container(
                              height: 22,
                              width: 22,
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(.4),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Icon(
                                Icons.zoom_out_map_rounded,
                                color: Colors.white,
                                size: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _videoCard() {
    final url = _fullUrl(job.videoPath);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Section Header ─────────────────────────────────────────
          Container(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.05),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(22),
              ),
            ),
            child: Row(
              children: [
                Container(
                  height: 36,
                  width: 36,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.videocam_rounded,
                    color: AppColors.primary,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  "Vehicle Video",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.secondary,
                  ),
                ),
              ],
            ),
          ),

          // ── Video Player Launcher ──────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(14),
            child: GestureDetector(
              onTap: () {
                // Opens full-screen video player screen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => _VideoPlayerScreen(url: url),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(.2),
                    width: 1.5,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    children: [
                      // Background gradient
                      Container(
                        height: 150,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.secondary.withOpacity(.9),
                              AppColors.primary.withOpacity(.7),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),

                      // Decorative circles
                      Positioned(
                        top: -20,
                        right: -20,
                        child: Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(.06),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: -30,
                        left: -10,
                        child: Container(
                          height: 120,
                          width: 120,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(.05),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),

                      // Content
                      SizedBox(
                        height: 150,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Play button
                            Container(
                              height: 64,
                              width: 64,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(.2),
                                    blurRadius: 16,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.play_arrow_rounded,
                                color: AppColors.primary,
                                size: 36,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 16),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Vehicle Video",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(.2),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: const Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.touch_app_rounded,
                                            color: Colors.white,
                                            size: 13,
                                          ),
                                          SizedBox(width: 4),
                                          Text(
                                            "Tap to Play",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      job.videoPath,
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(.7),
                                        fontSize: 11,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Video Card ────────────────────────────────────────────────────
  // Widget _videoCard() {
  //   final url = _fullUrl(job.videoPath);
  //   return Container(
  //     width: double.infinity,
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(22),
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withOpacity(.05),
  //           blurRadius: 14,
  //           offset: const Offset(0, 5),
  //         ),
  //       ],
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         // Header
  //         Container(
  //           padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
  //           decoration: BoxDecoration(
  //             color: AppColors.primary.withOpacity(.05),
  //             borderRadius: const BorderRadius.vertical(
  //               top: Radius.circular(22),
  //             ),
  //           ),
  //           child: Row(
  //             children: [
  //               Container(
  //                 height: 36,
  //                 width: 36,
  //                 decoration: BoxDecoration(
  //                   color: AppColors.primary.withOpacity(.12),
  //                   borderRadius: BorderRadius.circular(10),
  //                 ),
  //                 child: const Icon(
  //                   Icons.videocam_rounded,
  //                   color: AppColors.primary,
  //                   size: 18,
  //                 ),
  //               ),
  //               const SizedBox(width: 12),
  //               const Text(
  //                 "Vehicle Video",
  //                 style: TextStyle(
  //                   fontSize: 16,
  //                   fontWeight: FontWeight.w700,
  //                   color: AppColors.secondary,
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //         // Video Tile
  //         Padding(
  //           padding: const EdgeInsets.all(14),
  //           child: GestureDetector(
  //             onTap: () {
  //               // ✅ Uncomment after adding url_launcher:
  //               // launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  //             },
  //             child: Container(
  //               decoration: BoxDecoration(
  //                 gradient: LinearGradient(
  //                   colors: [
  //                     AppColors.secondary.withOpacity(.06),
  //                     AppColors.primary.withOpacity(.06),
  //                   ],
  //                 ),
  //                 borderRadius: BorderRadius.circular(16),
  //                 border: Border.all(
  //                   color: AppColors.primary.withOpacity(.2),
  //                   width: 1.5,
  //                 ),
  //               ),
  //               child: Column(
  //                 children: [
  //                   // Thumbnail / Play area
  //                   Container(
  //                     height: 130,
  //                     decoration: BoxDecoration(
  //                       color: AppColors.secondary.withOpacity(.08),
  //                       borderRadius: const BorderRadius.vertical(
  //                         top: Radius.circular(14),
  //                       ),
  //                     ),
  //                     child: Stack(
  //                       alignment: Alignment.center,
  //                       children: [
  //                         // Play glow button
  //                         Container(
  //                           height: 60,
  //                           width: 60,
  //                           decoration: BoxDecoration(
  //                             color: AppColors.primary,
  //                             shape: BoxShape.circle,
  //                             boxShadow: [
  //                               BoxShadow(
  //                                 color: AppColors.primary.withOpacity(.4),
  //                                 blurRadius: 18,
  //                                 spreadRadius: 2,
  //                               ),
  //                             ],
  //                           ),
  //                           child: const Icon(
  //                             Icons.play_arrow_rounded,
  //                             color: Colors.white,
  //                             size: 34,
  //                           ),
  //                         ),
  //                         // VIDEO badge
  //                         Positioned(
  //                           top: 10,
  //                           right: 10,
  //                           child: Container(
  //                             padding: const EdgeInsets.symmetric(
  //                               horizontal: 8,
  //                               vertical: 4,
  //                             ),
  //                             decoration: BoxDecoration(
  //                               color: Colors.black.withOpacity(.5),
  //                               borderRadius: BorderRadius.circular(8),
  //                             ),
  //                             child: const Row(
  //                               children: [
  //                                 Icon(
  //                                   Icons.videocam_rounded,
  //                                   color: Colors.white,
  //                                   size: 13,
  //                                 ),
  //                                 SizedBox(width: 4),
  //                                 Text(
  //                                   "VIDEO",
  //                                   style: TextStyle(
  //                                     color: Colors.white,
  //                                     fontSize: 10,
  //                                     fontWeight: FontWeight.bold,
  //                                   ),
  //                                 ),
  //                               ],
  //                             ),
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                   // URL info row
  //                   Padding(
  //                     padding: const EdgeInsets.symmetric(
  //                       horizontal: 14,
  //                       vertical: 12,
  //                     ),
  //                     child: Row(
  //                       children: [
  //                         Container(
  //                           height: 36,
  //                           width: 36,
  //                           decoration: BoxDecoration(
  //                             color: AppColors.primary.withOpacity(.1),
  //                             borderRadius: BorderRadius.circular(10),
  //                           ),
  //                           child: const Icon(
  //                             Icons.link_rounded,
  //                             color: AppColors.primary,
  //                             size: 18,
  //                           ),
  //                         ),
  //                         const SizedBox(width: 10),
  //                         Expanded(
  //                           child: Column(
  //                             crossAxisAlignment: CrossAxisAlignment.start,
  //                             children: [
  //                               const Text(
  //                                 "Tap to play video",
  //                                 style: TextStyle(
  //                                   fontWeight: FontWeight.w700,
  //                                   color: AppColors.secondary,
  //                                   fontSize: 13,
  //                                 ),
  //                               ),
  //                               const SizedBox(height: 2),
  //                               Text(
  //                                 url,
  //                                 style: const TextStyle(
  //                                   fontSize: 11,
  //                                   color: AppColors.textSecondary,
  //                                 ),
  //                                 overflow: TextOverflow.ellipsis,
  //                                 maxLines: 1,
  //                               ),
  //                             ],
  //                           ),
  //                         ),
  //                         const Icon(
  //                           Icons.open_in_new_rounded,
  //                           color: AppColors.primary,
  //                           size: 18,
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}

// ═══════════════════════════════════════════════════════════════════
//  FULLSCREEN IMAGE VIEWER
// ═══════════════════════════════════════════════════════════════════
class _ImageViewerScreen extends StatefulWidget {
  final List<String> urls;
  final int initialIndex;
  const _ImageViewerScreen({required this.urls, required this.initialIndex});

  @override
  State<_ImageViewerScreen> createState() => _ImageViewerScreenState();
}

class _ImageViewerScreenState extends State<_ImageViewerScreen> {
  late final PageController _pageCtrl;
  late int _current;

  @override
  void initState() {
    super.initState();
    _current = widget.initialIndex;
    _pageCtrl = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // ── PageView ─────────────────────────────────────────────
          PageView.builder(
            controller: _pageCtrl,
            itemCount: widget.urls.length,
            onPageChanged: (i) => setState(() => _current = i),
            itemBuilder: (_, i) => Hero(
              tag: 'img_$i',
              child: InteractiveViewer(
                minScale: 0.5,
                maxScale: 4.0,
                child: Center(
                  child: Image.network(
                    widget.urls[i],
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.broken_image_rounded,
                          color: Colors.white54,
                          size: 60,
                        ),
                        SizedBox(height: 12),
                        Text(
                          "Image not available",
                          style: TextStyle(color: Colors.white54),
                        ),
                      ],
                    ),
                    loadingBuilder: (_, child, progress) => progress == null
                        ? child
                        : const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primary,
                            ),
                          ),
                  ),
                ),
              ),
            ),
          ),

          // ── Top Bar ──────────────────────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 8,
                left: 16,
                right: 16,
                bottom: 12,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black.withOpacity(.7), Colors.transparent],
                ),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "${_current + 1} / ${widget.urls.length}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Dot Indicators ───────────────────────────────────────
          if (widget.urls.length > 1)
            Positioned(
              bottom: MediaQuery.of(context).padding.bottom + 20,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  widget.urls.length,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 6,
                    width: i == _current ? 22 : 6,
                    decoration: BoxDecoration(
                      color: i == _current
                          ? AppColors.primary
                          : Colors.white.withOpacity(.4),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ── Helper ────────────────────────────────────────────────────────
class _DetailRow {
  final String label;
  final String value;
  final IconData icon;
  const _DetailRow(this.label, this.value, this.icon);
}

class _VideoPlayerScreen extends StatefulWidget {
  final String url;
  const _VideoPlayerScreen({required this.url});

  @override
  State<_VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<_VideoPlayerScreen> {
  //late VideoPlayerController _videoCtrl;
  VideoPlayerController? _videoCtrl;
  ChewieController? _chewieCtrl;
  bool _isInitialized = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  Future<void> _initVideo() async {
    try {
      debugPrint("VIDEO URL => ${widget.url}");

      _videoCtrl = VideoPlayerController.networkUrl(Uri.parse(widget.url));

      await _videoCtrl!.initialize();

      debugPrint("VIDEO INITIALIZED");

      _chewieCtrl = ChewieController(
        videoPlayerController: _videoCtrl!,
        autoPlay: true,
      );

      setState(() {
        _isInitialized = true;
      });
    } catch (e) {
      debugPrint("VIDEO ERROR => $e");

      setState(() {
        _error = e.toString();
      });
    }
  }
  //
  // Future<void> _initVideo() async {
  //   try {
  //     // _videoCtrl = VideoPlayerController.networkUrl(Uri.parse(widget.url));
  //     _videoCtrl = VideoPlayerController.networkUrl(Uri.parse(widget.url));
  //     await _videoCtrl.initialize();
  //
  //     _chewieCtrl = ChewieController(
  //       videoPlayerController: _videoCtrl,
  //       autoPlay: true,
  //       looping: false,
  //       allowFullScreen: true,
  //       allowMuting: true,
  //       showControls: true,
  //       materialProgressColors: ChewieProgressColors(
  //         playedColor: AppColors.primary,
  //         handleColor: AppColors.primary,
  //         bufferedColor: AppColors.primary.withOpacity(.3),
  //         backgroundColor: Colors.white.withOpacity(.2),
  //       ),
  //       placeholder: Container(color: Colors.black),
  //       errorBuilder: (context, errorMessage) => Center(
  //         child: Column(
  //           mainAxisAlignment: MainAxisAlignment.center,
  //           children: [
  //             const Icon(
  //               Icons.error_outline_rounded,
  //               color: Colors.white54,
  //               size: 48,
  //             ),
  //             const SizedBox(height: 12),
  //             Text(
  //               errorMessage,
  //               style: const TextStyle(color: Colors.white54),
  //               textAlign: TextAlign.center,
  //             ),
  //           ],
  //         ),
  //       ),
  //     );
  //
  //     setState(() => _isInitialized = true);
  //   } catch (e) {
  //     setState(() => _error = e.toString());
  //   }
  // }

  // @override
  // void dispose() {
  //   _videoCtrl.dispose();
  //   _chewieCtrl?.dispose();
  //   super.dispose();
  // }
  @override
  void dispose() {
    _videoCtrl?.dispose();
    _chewieCtrl?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // ── Video ────────────────────────────────────────────────
          Center(
            child: _error != null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.videocam_off_rounded,
                        color: Colors.white54,
                        size: 60,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        "Could not load video",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Text(
                          _error!,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  )
                : !_isInitialized
                ? const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(color: AppColors.primary),
                      SizedBox(height: 16),
                      Text(
                        "Loading video...",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  )
                : Chewie(controller: _chewieCtrl!),
          ),

          // ── Top Bar ──────────────────────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 8,
                left: 16,
                right: 16,
                bottom: 16,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black.withOpacity(.7), Colors.transparent],
                ),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Text(
                    "Vehicle Video",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
