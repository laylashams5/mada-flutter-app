import 'package:flutter/material.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/screens/services/sub_procedure_information_screen.dart';
import 'package:mada/widgets/custom_button_widget.dart';
import 'package:mada/widgets/dropdown_menu_input_widget.dart';
import 'package:mada/widgets/header_widget.dart' show HeaderWidget;
import 'package:mada/widgets/textfield_input_widget.dart';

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
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final isArabic = LocalizationHelper.isArabic(context);
    final appColors = AppColors();

    return Scaffold(
      backgroundColor:
          isDarkMode ? appColors.getBackgroundColor(isDarkMode) : whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            HeaderWidget(
              onNavigationTap: () {
                Navigator.pop(context);
              },
              title: AppLocalizations.of(context)!.translate('order_details'),
              subtitle: AppLocalizations.of(context)!
                  .translate('verify_data_before_sending'),
              buttonSize: 50,
              iconSize: 40,
              buttonColor: grayColor.withOpacity(0.1),
            ),
            
            const SizedBox(height: 20),

            // Form Fields
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    _buildFormField(
                      AppLocalizations.of(context)!.translate('main_procedure'),
                      '${widget.mainProcedureCode} ${AppLocalizations.of(context)!.translate('main_procedure')}',
                      hasDropdown: true,
                      isDarkMode: isDarkMode,
                      appColors: appColors,
                    ),
                    _buildFormField(
                      AppLocalizations.of(context)!.translate('sub_procedure'),
                      '${widget.subProcedureCode} ${AppLocalizations.of(context)!.translate('sub_procedure')}',
                      hasDropdown: true,
                      isDarkMode: isDarkMode,
                      appColors: appColors,
                    ),
                    _buildFormField(
                      AppLocalizations.of(context)!.translate('state'),
                      '${widget.stateCode} ${AppLocalizations.of(context)!.translate('all_states')}',
                      hasDropdown: true,
                      isDarkMode: isDarkMode,
                      appColors: appColors,
                    ),
                    _buildFormField(
                      AppLocalizations.of(context)!.translate('ministry'),
                      AppLocalizations.of(context)!
                          .translate('urban_planning_ministry'),
                      hasDropdown: false,
                      isDarkMode: isDarkMode,
                      appColors: appColors,
                    ),
                    _buildFormField(
                      AppLocalizations.of(context)!.translate('department'),
                      AppLocalizations.of(context)!
                          .translate('building_licensing_department'),
                      hasDropdown: false,
                      isDarkMode: isDarkMode,
                      appColors: appColors,
                    ),
                    _buildFormField(
                      AppLocalizations.of(context)!.translate('branch'),
                      AppLocalizations.of(context)!.translate('branch_0001'),
                      hasDropdown: false,
                      isDarkMode: isDarkMode,
                      appColors: appColors,
                    ),
                    _buildFormField(
                      AppLocalizations.of(context)!.translate('section'),
                      AppLocalizations.of(context)!
                          .translate('architectural_section'),
                      hasDropdown: false,
                      isDarkMode: isDarkMode,
                      appColors: appColors,
                    ),
                    _buildFormField(
                      AppLocalizations.of(context)!.translate('employee'),
                      AppLocalizations.of(context)!
                          .translate('architectural_section_engineer'),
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
                label: AppLocalizations.of(context)!.translate('next'),
                textColor: whiteColor,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SubProcedureInformationScreen(
                        mainProcedureCode: widget.mainProcedureCode,
                        subProcedureCode: widget.subProcedureCode,
                        stateCode: widget.stateCode,
                      ),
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

  Widget _buildFormField(
    String label,
    String value, {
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
          if (hasDropdown)
            DropdownMenuInputWidget<String>(
              hintText: value,
              options: [value],
              selectedValue: value,
              getDisplayValue: (option) => option,
              onChanged: (newValue) {
                // Handle dropdown change
              },
            )
          else
            TextfieldInputWidget(
              hintText: value,
              controller: TextEditingController(text: value),
            ),
        ],
      ),
    );
  }
}
