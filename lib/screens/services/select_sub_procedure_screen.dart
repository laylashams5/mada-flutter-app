import 'package:flutter/material.dart';
import 'package:mada/screens/services/select_state_screen.dart';
import 'package:mada/widgets/custom_button_widget.dart';
import 'package:mada/widgets/textfield_input_widget.dart';

import '../../localization/localization_helper.dart';
import '../../theme/app_theme.dart';

class SelectSubProcedureScreen extends StatefulWidget {
  final String mainProcedureCode;
  
  const SelectSubProcedureScreen({
    super.key,
    required this.mainProcedureCode,
  });

  @override
  State<SelectSubProcedureScreen> createState() => _SelectSubProcedureScreenState();
}

class _SelectSubProcedureScreenState extends State<SelectSubProcedureScreen> {
  String? selectedSubProcedure;
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> subProcedures = [
    {'code': '01.01', 'name': 'إجراء فرعي'},
    {'code': '01.02', 'name': 'إجراء فرعي'},
    {'code': '01.03', 'name': 'إجراء فرعي'},
    {'code': '01.04', 'name': 'إجراء فرعي'},
    {'code': '01.05', 'name': 'إجراء فرعي'},
    {'code': '02.01', 'name': 'إجراء فرعي'},
    {'code': '02.02', 'name': 'إجراء فرعي'},
    {'code': '02.03', 'name': 'إجراء فرعي'},
    {'code': '03.01', 'name': 'إجراء فرعي'},
  ];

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
                          LocalizationHelper.getString(context, 'select_sub_procedure'),
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: appColors.getTextPrimaryColor(isDarkMode),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          LocalizationHelper.getString(context, 'select_sub_procedure_description'),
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

            // Search Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextfieldInputWidget(
                hintText: LocalizationHelper.getString(context, 'search_procedure_hint'),
                controller: _searchController,
                icon: Icons.search,
              ),
            ),

            const SizedBox(height: 20),

            // Sub-Procedures List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: subProcedures.length,
                itemBuilder: (context, index) {
                  final subProcedure = subProcedures[index];
                  final isSelected = selectedSubProcedure == subProcedure['code'];
                  
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: isSelected 
                          ? appColors.getPrimaryColor(isDarkMode).withOpacity(0.1) 
                          : appColors.getCardColor(isDarkMode),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: appColors.getShimmerBaseColor(isDarkMode).withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ListTile(
                      leading: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected 
                                ? appColors.getPrimaryColor(isDarkMode) 
                                : appColors.getBorderColor(isDarkMode),
                            width: 2,
                          ),
                          color: isSelected 
                              ? appColors.getPrimaryColor(isDarkMode) 
                              : withoutColor,
                        ),
                        child: isSelected
                            ? Icon(
                                Icons.check,
                                color: whiteColor,
                                size: 16,
                              )
                            : null,
                      ),
                      title: Text(
                        '${subProcedure['code']} ${subProcedure['name']}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: appColors.getTextPrimaryColor(isDarkMode),
                        ),
                      ),
                      onTap: () {
                        setState(() {
                          selectedSubProcedure = subProcedure['code'];
                        });
                      },
                    ),
                  );
                },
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
                onPressed: selectedSubProcedure != null
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SelectStateScreen(
                              mainProcedureCode: widget.mainProcedureCode,
                              subProcedureCode: selectedSubProcedure!,
                            ),
                          ),
                        );
                      }
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
} 