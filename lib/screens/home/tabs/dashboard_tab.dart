import 'package:flutter/material.dart';

import '../../../config/app_config.dart';
import '../../../theme/app_theme.dart';

class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConfig.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'مرحباً، أحمد!',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: textPrimaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'استعد لتعلم تطوير تطبيقات الموبايل',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: textSecondaryColor,
                        ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: primaryColor,
                    child: Text(
                      'أ',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
              
              // Quick Stats
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      context,
                      'الدورات المكتملة',
                      '12',
                      Icons.school,
                      successColor,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildStatCard(
                      context,
                      'المشاريع المنتهية',
                      '8',
                      Icons.work,
                      primaryColor,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      context,
                      'ساعات التعلم',
                      '156',
                      Icons.timer,
                      secondaryColor,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildStatCard(
                      context,
                      'الشهادات',
                      '5',
                      Icons.verified,
                      warningColor,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
              
              // Quick Actions
              Text(
                'إجراءات سريعة',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: textPrimaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),
              
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildQuickActionCard(
                    context,
                    'بدء دورة جديدة',
                    Icons.play_circle_filled,
                    primaryColor,
                    () {
                      Navigator.pushNamed(context, '/courses');
                    },
                  ),
                  _buildQuickActionCard(
                    context,
                    'إنشاء مشروع',
                    Icons.add_circle,
                    secondaryColor,
                    () {
                      Navigator.pushNamed(context, '/create-project');
                    },
                  ),
                  _buildQuickActionCard(
                    context,
                    'المعرض',
                    Icons.photo_library,
                    successColor,
                    () {
                      Navigator.pushNamed(context, '/gallery');
                    },
                  ),
                  _buildQuickActionCard(
                    context,
                    'المساعدة',
                    Icons.help,
                    warningColor,
                    () {
                      Navigator.pushNamed(context, '/help');
                    },
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
              
              // Recent Activities
              Text(
                'النشاطات الأخيرة',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: textPrimaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),
              
              _buildActivityItem(
                context,
                'أكملت دورة Flutter الأساسية',
                'منذ ساعتين',
                Icons.school,
                successColor,
              ),
              _buildActivityItem(
                context,
                'أنشأت مشروع تطبيق المهام',
                'منذ يوم واحد',
                Icons.work,
                primaryColor,
              ),
              _buildActivityItem(
                context,
                'حصلت على شهادة Dart',
                'منذ 3 أيام',
                Icons.verified,
                warningColor,
              ),
              _buildActivityItem(
                context,
                'انضممت إلى مجتمع المطورين',
                'منذ أسبوع',
                Icons.group,
                infoColor,
              ),
              
              const SizedBox(height: 32),
              
              // Continue Learning
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppConfig.largePadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'استمر في التعلم',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: textPrimaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: primaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.flutter_dash,
                              color: primaryColor,
                              size: 30,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Flutter المتقدم',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '75% مكتمل',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: textSecondaryColor,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                LinearProgressIndicator(
                                  value: 0.75,
                                  backgroundColor: dividerColor,
                                  valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/course-details');
                          },
                          child: const Text('استمر في التعلم'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConfig.defaultPadding),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32,
              color: color,
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: textSecondaryColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(AppConfig.defaultPadding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 40,
                color: color,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: textPrimaryColor,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityItem(
    BuildContext context,
    String title,
    String time,
    IconData icon,
    Color color,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: color,
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          time,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: textSecondaryColor,
          ),
        ),
        trailing: Icon(
          Icons.chevron_right,
          color: textLightColor,
        ),
      ),
    );
  }
} 