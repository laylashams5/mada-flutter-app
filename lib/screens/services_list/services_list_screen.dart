import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../localization/localization_helper.dart';
import '../../theme/app_theme.dart';

class ServicesListScreen extends StatelessWidget {
  const ServicesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = LocalizationHelper.isDarkMode(context);
    final isArabic = LocalizationHelper.isArabic(context);
    final appColors = AppColors();
    
    final serviceList = <Map<String, dynamic>>[
      {
        'icon': 'assets/imgs/order1.svg',
        'title': 'طلب ترخيص بناء',
        'subtitle': 'ترخيص بناء فيللا سكنية',
        'status': 'pending',
        'date': '2024-01-15',
        'statusColor': Colors.orange,
      },
      {
        'icon': 'assets/imgs/order2.svg',
        'title': 'خدمة مساحة',
        'subtitle': 'قياس مساحة قطعة أرض',
        'status': 'completed',
        'date': '2024-01-10',
        'statusColor': Colors.green,
      },
      {
        'icon': 'assets/imgs/ser.svg',
        'title': 'طلب خدمة أراضي',
        'subtitle': 'استعلام عن ملكية أرض',
        'status': 'in_progress',
        'date': '2024-01-12',
        'statusColor': Colors.blue,
      },
      {
        'icon': 'assets/imgs/lis.svg',
        'title': 'تجديد ترخيص',
        'subtitle': 'تجديد ترخيص محل تجاري',
        'status': 'pending',
        'date': '2024-01-18',
        'statusColor': Colors.orange,
      },
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment:
            isArabic ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            LocalizationHelper.getString(context, 'service_requests'),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: appColors.getTextPrimaryColor(isDarkMode),
            ),
            textAlign: isArabic ? TextAlign.right : TextAlign.left,
          ),
          
          const SizedBox(height: 8),
          
          Text(
            '${serviceList.length} طلب خدمة',
            style: TextStyle(
              fontSize: 16,
              color: appColors.getTextSecondaryColor(isDarkMode),
            ),
            textAlign: isArabic ? TextAlign.right : TextAlign.left,
          ),
          
          const SizedBox(height: 24),
          
          // Services List
          Expanded(
            child: ListView.builder(
              itemCount: serviceList.length,
              itemBuilder: (context, index) {
                final service = serviceList[index];
                return _buildServiceListItem(
                  context,
                  service,
                  isDarkMode,
                  isArabic,
                  appColors,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceListItem(BuildContext context, Map<String, dynamic> service,
      bool isDarkMode, bool isArabic, AppColors appColors) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: appColors.getCardColor(isDarkMode),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: appColors.getShimmerBaseColor(isDarkMode).withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Icon
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: (service['statusColor'] as Color).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: SvgPicture.asset(
                service['icon'] as String,
                width: 32,
                height: 32,
                color: service['statusColor'] as Color,
              ),
            ),
            
            const SizedBox(width: 16),
            
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service['title'] as String,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: appColors.getTextPrimaryColor(isDarkMode),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    service['subtitle'] as String,
                    style: TextStyle(
                      fontSize: 14,
                      color: appColors.getTextSecondaryColor(isDarkMode),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    service['date'] as String,
                    style: TextStyle(
                      fontSize: 12,
                      color: appColors.getTextSecondaryColor(isDarkMode),
                    ),
                  ),
                ],
              ),
            ),
            
            // Status
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: (service['statusColor'] as Color).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                _getStatusText(service['status'] as String),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: service['statusColor'] as Color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'pending':
        return 'في الانتظار';
      case 'completed':
        return 'مكتمل';
      case 'in_progress':
        return 'قيد التنفيذ';
      default:
        return 'جديد';
    }
  }
}
