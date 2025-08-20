import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../localization/localization_helper.dart';
import '../../theme/app_theme.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = LocalizationHelper.isDarkMode(context);
    final isArabic = LocalizationHelper.isArabic(context);
    final appColors = AppColors();
    
    final tasks = <Map<String, dynamic>>[
      {
        'icon': 'assets/imgs/checkup-list.svg',
        'title': 'مراجعة طلبات الخدمات',
        'subtitle': 'طلبات جديدة تحتاج مراجعة',
        'count': 5,
        'status': 'pending',
        'color': Colors.orange,
      },
      {
        'icon': 'assets/imgs/subtask.svg',
        'title': 'متابعة الطلبات الجارية',
        'subtitle': 'طلبات قيد المعالجة',
        'count': 3,
        'status': 'in_progress',
        'color': Colors.blue,
      },
      {
        'icon': 'assets/imgs/notifications.svg',
        'title': 'الإشعارات الجديدة',
        'subtitle': 'رسائل وتحديثات جديدة',
        'count': 2,
        'status': 'new',
        'color': Colors.green,
      },
      {
        'icon': 'assets/imgs/order1.svg',
        'title': 'طلبات تحتاج موافقة',
        'subtitle': 'طلبات تنتظر الموافقة النهائية',
        'count': 1,
        'status': 'approval',
        'color': Colors.purple,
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
            LocalizationHelper.getString(context, 'tasks'),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: appColors.getTextPrimaryColor(isDarkMode),
            ),
            textAlign: isArabic ? TextAlign.right : TextAlign.left,
          ),
          
          const SizedBox(height: 8),
          
          Text(
            '${tasks.length} مهمة مطلوبة',
            style: TextStyle(
              fontSize: 16,
              color: appColors.getTextSecondaryColor(isDarkMode),
            ),
            textAlign: isArabic ? TextAlign.right : TextAlign.left,
          ),
          
          const SizedBox(height: 24),
          
          // Tasks List
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return _buildTaskItem(
                  context,
                  task,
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

  Widget _buildTaskItem(BuildContext context, Map<String, dynamic> task,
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
                color: (task['color'] as Color).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: SvgPicture.asset(
                task['icon'] as String,
                width: 32,
                height: 32,
                color: task['color'] as Color,
              ),
            ),
            
            const SizedBox(width: 16),
            
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task['title'] as String,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: appColors.getTextPrimaryColor(isDarkMode),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    task['subtitle'] as String,
                    style: TextStyle(
                      fontSize: 14,
                      color: appColors.getTextSecondaryColor(isDarkMode),
                    ),
                  ),
                ],
              ),
            ),
            
            // Count Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: (task['color'] as Color),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${task['count']}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
