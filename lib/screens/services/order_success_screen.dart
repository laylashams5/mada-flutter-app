import 'package:flutter/material.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/widgets/custom_button_widget.dart';

import '../../localization/localization_helper.dart';
import '../../theme/app_theme.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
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
                      AppLocalizations.of(context)!.translate('request_sent_successfully'),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: successColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    const SizedBox(height: 12),
                    
                    Text(
                      AppLocalizations.of(context)!.translate('request_review_notification'),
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
                            AppLocalizations.of(context)!.translate('order_details'),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: appColors.getTextPrimaryColor(isDarkMode),
                            ),
                          ),
                          const SizedBox(height: 16),
                          
                          _buildDetailRow(
                            AppLocalizations.of(context)!.translate('request_number'),
                            'REQ-647832',
                            isDarkMode,
                          ),
                          _buildDetailRow(
                            AppLocalizations.of(context)!.translate('state'),
                            '00 ${AppLocalizations.of(context)!.translate('all_states')}',
                            isDarkMode,
                          ),
                          _buildDetailRow(
                            AppLocalizations.of(context)!.translate('procedure'),
                            '01 ${AppLocalizations.of(context)!.translate('main_procedure')}',
                            isDarkMode,
                          ),
                          _buildDetailRow(
                            AppLocalizations.of(context)!.translate('ministry'),
                            AppLocalizations.of(context)!.translate('urban_planning_ministry'),
                            isDarkMode,
                          ),
                          _buildDetailRow(
                            AppLocalizations.of(context)!.translate('department'),
                            AppLocalizations.of(context)!.translate('building_licensing_department'),
                            isDarkMode,
                          ),
                          _buildDetailRow(
                            AppLocalizations.of(context)!.translate('branch'),
                            AppLocalizations.of(context)!.translate('branch_0001'),
                            isDarkMode,
                          ),
                          _buildDetailRow(
                            AppLocalizations.of(context)!.translate('section'),
                            AppLocalizations.of(context)!.translate('section_0001'),
                            isDarkMode,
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
                label: AppLocalizations.of(context)!.translate('my_procedures_list'),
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

  Widget _buildDetailRow(String label, String value, bool isDarkMode) {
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
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDarkMode ? whiteColor : blackColor,
            ),
          ),
        ],
      ),
    );
  }
} 