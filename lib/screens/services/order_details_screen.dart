import 'package:flutter/material.dart';
import 'package:mada/screens/services/order_success_screen.dart';
import 'package:mada/widgets/custom_button_widget.dart';

import '../../localization/localization_helper.dart';
import '../../theme/app_theme.dart';

class OrderDetailsScreen extends StatefulWidget {
  final String mainProcedureCode;
  final String subProcedureCode;
  final String stateCode;
  
  const OrderDetailsScreen({
    super.key,
    required this.mainProcedureCode,
    required this.subProcedureCode,
    required this.stateCode,
  });

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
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
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: appColors.getCardColor(isDarkMode),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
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
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: grayColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(
                          Icons.arrow_back_ios,
                          size: 24,
                          color: appColors.getIconColor(isDarkMode),
                        ),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          LocalizationHelper.getString(context, 'order_details'),
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: appColors.getTextPrimaryColor(isDarkMode),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          LocalizationHelper.getString(context, 'verify_data_before_sending'),
                          style: TextStyle(
                            fontSize: 14,
                            color: appColors.getTextSecondaryColor(isDarkMode),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Form Fields
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    _buildFormField(
                      LocalizationHelper.getString(context, 'main_procedure'),
                      '${widget.mainProcedureCode} ${LocalizationHelper.getString(context, 'main_procedure')}',
                      hasDropdown: true,
                      isDarkMode: isDarkMode,
                      appColors: appColors,
                    ),
                    
                    _buildFormField(
                      LocalizationHelper.getString(context, 'sub_procedure'),
                      '${widget.subProcedureCode} ${LocalizationHelper.getString(context, 'sub_procedure')}',
                      hasDropdown: true,
                      isDarkMode: isDarkMode,
                      appColors: appColors,
                    ),
                    
                    _buildFormField(
                      LocalizationHelper.getString(context, 'state'),
                      '${widget.stateCode} ${LocalizationHelper.getString(context, 'all_states')}',
                      hasDropdown: true,
                      isDarkMode: isDarkMode,
                      appColors: appColors,
                    ),
                    
                    _buildFormField(
                      LocalizationHelper.getString(context, 'ministry'),
                      LocalizationHelper.getString(context, 'urban_planning_ministry'),
                      hasDropdown: false,
                      isDarkMode: isDarkMode,
                      appColors: appColors,
                    ),
                    
                    _buildFormField(
                      LocalizationHelper.getString(context, 'department'),
                      LocalizationHelper.getString(context, 'building_licensing_department'),
                      hasDropdown: false,
                      isDarkMode: isDarkMode,
                      appColors: appColors,
                    ),
                    
                    _buildFormField(
                      LocalizationHelper.getString(context, 'branch'),
                      LocalizationHelper.getString(context, 'branch_0001'),
                      hasDropdown: false,
                      isDarkMode: isDarkMode,
                      appColors: appColors,
                    ),
                    
                    _buildFormField(
                      LocalizationHelper.getString(context, 'section'),
                      LocalizationHelper.getString(context, 'architectural_section'),
                      hasDropdown: false,
                      isDarkMode: isDarkMode,
                      appColors: appColors,
                    ),
                    
                    _buildFormField(
                      LocalizationHelper.getString(context, 'employee'),
                      LocalizationHelper.getString(context, 'architectural_section_engineer'),
                      hasDropdown: false,
                      isDarkMode: isDarkMode,
                      appColors: appColors,
                    ),
                  ],
                ),
              ),
            ),

            // Next Button
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              margin: const EdgeInsets.only(bottom: 20),
              child: CustomButtonWidget(
                backgroundColor: appColors.getPrimaryColor(isDarkMode),
                label: LocalizationHelper.getString(context, 'next'),
                textColor: whiteColor,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OrderSuccessScreen(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormField(String label, String value, {
    required bool hasDropdown,
    required bool isDarkMode,
    required AppColors appColors,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: appColors.getTextPrimaryColor(isDarkMode),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
              children: [
                Expanded(
                  child: Text(
                    value,
                    style: TextStyle(
                      fontSize: 16,
                      color: appColors.getTextPrimaryColor(isDarkMode),
                    ),
                  ),
                ),
                if (hasDropdown)
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: appColors.getTextSecondaryColor(isDarkMode),
                    size: 24,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
} 