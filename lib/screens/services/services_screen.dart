import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/widgets/custom_button_widget.dart';

import '../../localization/localization_helper.dart';
import '../../theme/app_theme.dart';
import 'select_main_procedure_screen.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  Map<String, dynamic> _getServiceData(BuildContext context, int index) {
    final services = [
      {
        'icon': 'assets/imgs/ser-more.svg',
        'title': AppLocalizations.of(context)!.translate('driving_license'),
        'duration': AppLocalizations.of(context)!.translate('working_days'),
      },
      {
        'icon': 'assets/imgs/ser-more.svg',
        'title': AppLocalizations.of(context)!.translate('passport_issuance'),
        'duration': AppLocalizations.of(context)!.translate('working_days'),
      },
      {
        'icon': 'assets/imgs/ser-more.svg',
        'title': AppLocalizations.of(context)!.translate('national_id_card'),
        'duration': AppLocalizations.of(context)!.translate('working_days'),
      },
      {
        'icon': 'assets/imgs/ser-more.svg',
        'title': AppLocalizations.of(context)!.translate('building_licenses'),
        'duration': AppLocalizations.of(context)!.translate('working_days'),
      },
      {
        'icon': 'assets/imgs/ser-more.svg',
        'title': AppLocalizations.of(context)!.translate('land_services'),
        'duration': AppLocalizations.of(context)!.translate('working_days'),
      },
      {
        'icon': 'assets/imgs/ser-more.svg',
        'title': AppLocalizations.of(context)!.translate('payment'),
        'duration': AppLocalizations.of(context)!.translate('working_days'),
      },
    ];
    return services[index % services.length];
  }

  List<Map<String, dynamic>> _getOrdersData(BuildContext context) {
    return [
      {
        'icon': 'assets/imgs/order1.svg',
        'title':  AppLocalizations.of(context)!.translate('national_id_card'),
        'subtitle': AppLocalizations.of(context)!.translate('id_issuance_renewal'),
        'status': AppLocalizations.of(context)!.translate('completed'),
        'statusColor': Colors.green,
      },
      {
        'icon': 'assets/imgs/order2.svg',
        'title': AppLocalizations.of(context)!.translate('passport_issuance'),
        'subtitle': AppLocalizations.of(context)!.translate('new_passport_request'),
        'status': AppLocalizations.of(context)!.translate('in_progress'),
        'statusColor': Colors.orange,
      },
      {
        'icon': 'assets/imgs/ser.svg',
        'title': AppLocalizations.of(context)!.translate('land_service_request'),
        'subtitle': AppLocalizations.of(context)!.translate('land_inquiry'),
        'status': AppLocalizations.of(context)!.translate('pending'),
        'statusColor': Colors.blue,
      },
      {
        'icon': 'assets/imgs/lis.svg',
        'title': AppLocalizations.of(context)!.translate('license_renewal'),
        'subtitle': AppLocalizations.of(context)!.translate('commercial_license'),
        'status': AppLocalizations.of(context)!.translate('completed'),
        'statusColor': Colors.green,
      },
    ];
  }

  Widget _buildServiceCard(
      BuildContext context,
      Map<String, dynamic> serviceData,
      bool isDarkMode,
      bool isArabic,
      AppColors appColors) {
    return Container(
      width: 160,
      decoration: BoxDecoration(
        color: appColors.getCardColor(isDarkMode),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: appColors.getBorderColor(isDarkMode),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: appColors.getShimmerBaseColor(isDarkMode).withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon
          SvgPicture.asset(
            serviceData['icon'] as String,
            width: 50,
            height: 50,
          ),

          const SizedBox(height: 12),
          // Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              serviceData['title'] as String,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: appColors.getTextPrimaryColor(isDarkMode),
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 8),
          // Duration
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: appColors.getShimmerHighlightColor(isDarkMode),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              serviceData['duration'] as String,
              style: TextStyle(
                fontSize: 12,
                color: appColors.getTextSecondaryColor(isDarkMode),
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 12),
          // Action Button
          Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: appColors.getPrimaryColor(isDarkMode),
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              Icons.add,
              color: whiteColor,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItem(
      BuildContext context,
      String iconPath,
      String title,
      String subtitle,
      String status,
      Color statusColor,
      bool isDarkMode,
      AppColors appColors) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: appColors.getCardColor(isDarkMode),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: appColors.getBorderColor(isDarkMode),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: appColors.getShimmerBaseColor(isDarkMode).withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon
          SvgPicture.asset(
            iconPath,
            width: 50,
            height: 50,
          ),

          const SizedBox(width: 20),

          // Text content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: appColors.getTextPrimaryColor(isDarkMode),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: appColors.getTextSecondaryColor(isDarkMode),
                  ),
                ),

                const SizedBox(height: 4),
                // Status
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: statusColor,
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

  Widget _buildProfileHeader(BuildContext context, bool isDarkMode,
      bool isArabic, AppColors appColors) {
    return Container(
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: Row(
        children: [
          // Profile picture
          CircleAvatar(
            radius: 20,
            backgroundColor: withoutColor,
            child: ClipOval(
              child: Image.asset(
                'assets/imgs/avatar.png',
                width: 40,
                height: 40,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Profile info
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.translate('welcome'),
                style: TextStyle(
                  fontSize: 14,
                  color: appColors.getTextSecondaryColor(isDarkMode),
                ),
                textAlign: isArabic ? TextAlign.right : TextAlign.left,
              ),
              const SizedBox(height: 2),
              Text(
                AppLocalizations.of(context)!.translate('engineer_architect_specialist'),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: appColors.getTextPrimaryColor(isDarkMode),
                ),
                textAlign: isArabic ? TextAlign.right : TextAlign.left,
              ),
            ],
          ),

          const Spacer(),
          // Notification bell
          SvgPicture.asset(
            'assets/imgs/notifications.svg',
            height: 40,
            color: appColors.getIconColor(isDarkMode),
          ),

          const SizedBox(width: 16),
          // Back button (double arrow)
          Transform(
            alignment: Alignment.center,
            transform: Matrix4.rotationY(isArabic ? 0 : 3.14159), // Flip horizontally for English
            child: SvgPicture.asset(
              'assets/imgs/back.svg',
              height: 40,
              color: appColors.getIconColor(isDarkMode),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final isArabic = LocalizationHelper.isArabic(context);
    final appColors = AppColors();

    return Container(
      color: isDarkMode ? blackColor : whiteColor,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            _buildProfileHeader(context, isDarkMode, isArabic, appColors),

            const SizedBox(height: 24),
            // Add Consultation Request Button
            SizedBox(
              height: 55,
              child: CustomButtonWidget(
                label: AppLocalizations.of(context)!.translate('add_consultation_request'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SelectMainProcedureScreen(),
                    ),
                  );
                },
                icon: Icons.add,
                backgroundColor: appColors.getPrimaryColor(isDarkMode),
                textColor: whiteColor,
              ),
            ),
            const SizedBox(height: 32),

            // Most Requested Services Section
            Text(
              AppLocalizations.of(context)!.translate('most_requested_services'),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: appColors.getTextPrimaryColor(isDarkMode),
              ),
            ),

            const SizedBox(height: 20),

            // Services Grid
            SizedBox(
              height: 200,
              child: GridView.builder(
                scrollDirection: Axis.horizontal,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.1,
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                  return _buildServiceCard(
                    context,
                    _getServiceData(context, index),
                    isDarkMode,
                    isArabic,
                    appColors,
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // Current Orders Section
            Text(
              AppLocalizations.of(context)!.translate('current_orders'),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: appColors.getTextPrimaryColor(isDarkMode),
              ),
            ),

            const SizedBox(height: 20),

            // Orders Grid (Horizontal)
            SizedBox(
              height: 160,
              child: GridView.builder(
                scrollDirection: Axis.horizontal,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.6,
                ),
                itemCount: _getOrdersData(context).length,
                itemBuilder: (context, index) {
                  final order = _getOrdersData(context)[index];
                  return _buildOrderItem(
                    context,
                    order['icon'] as String,
                    order['title'] as String,
                    order['subtitle'] as String,
                    order['status'] as String,
                    order['statusColor'] as Color,
                    isDarkMode,
                    appColors,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
