import 'package:flutter/material.dart';
import 'package:mada/widgets/custom_button_widget.dart';

import '../../localization/localization_helper.dart';
import '../../theme/app_theme.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = LocalizationHelper.isDarkMode(context);
    final isArabic = LocalizationHelper.isArabic(context);
    final appColors = AppColors();

    return Scaffold(
      backgroundColor: isDarkMode ? appColors.getBackgroundColor(isDarkMode) : whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            // Success Illustration
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Success Icon
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: successColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.check_circle,
                        color: successColor,
                        size: 80,
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Success Message
                    Text(
                      LocalizationHelper.getString(context, 'request_sent_successfully'),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: successColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    const SizedBox(height: 12),
                    
                    Text(
                      LocalizationHelper.getString(context, 'request_review_notification'),
                      style: TextStyle(
                        fontSize: 16,
                        color: appColors.getTextSecondaryColor(isDarkMode),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // Order Details
                    Container(
                      padding: const EdgeInsets.all(20),
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: appColors.getShimmerHighlightColor(isDarkMode),
                        borderRadius: BorderRadius.circular(16),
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
                        children: [
                          Text(
                            LocalizationHelper.getString(context, 'order_details'),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: appColors.getTextPrimaryColor(isDarkMode),
                            ),
                          ),
                          const SizedBox(height: 16),
                          
                          _buildDetailRow(
                            LocalizationHelper.getString(context, 'request_number'),
                            'REQ-647832',
                          ),
                          _buildDetailRow(
                            LocalizationHelper.getString(context, 'state'),
                            '00 ${LocalizationHelper.getString(context, 'all_states')}',
                          ),
                          _buildDetailRow(
                            LocalizationHelper.getString(context, 'procedure'),
                            '01 ${LocalizationHelper.getString(context, 'main_procedure')}',
                          ),
                          _buildDetailRow(
                            LocalizationHelper.getString(context, 'ministry'),
                            LocalizationHelper.getString(context, 'urban_planning_ministry'),
                          ),
                          _buildDetailRow(
                            LocalizationHelper.getString(context, 'department'),
                            LocalizationHelper.getString(context, 'building_licensing_department'),
                          ),
                          _buildDetailRow(
                            LocalizationHelper.getString(context, 'branch'),
                            LocalizationHelper.getString(context, 'branch_0001'),
                          ),
                          _buildDetailRow(
                            LocalizationHelper.getString(context, 'section'),
                            LocalizationHelper.getString(context, 'section_0001'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Button
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              margin: const EdgeInsets.only(bottom: 20),
              child: CustomButtonWidget(
                backgroundColor: appColors.getPrimaryColor(isDarkMode),
                label: LocalizationHelper.getString(context, 'my_procedures_list'),
                textColor: whiteColor,
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: grayColor,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: blackColor,
            ),
          ),
        ],
      ),
    );
  }
} 