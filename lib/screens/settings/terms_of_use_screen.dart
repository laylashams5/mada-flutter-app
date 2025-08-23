import 'package:flutter/material.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/widgets/custom_app_bar.dart';

class TermsOfUseScreen extends StatelessWidget {
  const TermsOfUseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final appColors = AppColors();

    return Scaffold(
      appBar: CustomAppBar(
        titleText: Text(
          AppLocalizations.of(context)!.translate('terms_of_use'),
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            fontFamily: Theme.of(context).brightness == Brightness.dark
                ? 'Tajawal'
                : 'Cairo',
          ),
        ),
        backgroundColor: whiteColor,
        bottomBorderColor: withoutColor,
        icon: Icons.arrow_back_ios,
        onBackPress: () => Navigator.of(context).pop(),
      ),
      backgroundColor: appColors.getBackgroundColor(isDarkMode),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: appColors.getPrimaryColor(isDarkMode).withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: appColors.getPrimaryColor(isDarkMode).withOpacity(0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${AppLocalizations.of(context)!.translate('terms_of_use')} - ${AppLocalizations.of(context)!.translate('mada')}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: appColors.getPrimaryColor(isDarkMode),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'آخر تحديث: 3 أغسطس 2025',
                    style: TextStyle(
                      fontSize: 14,
                      color: appColors.getTextSecondaryColor(isDarkMode),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Introduction Section
            _buildSection(
              context,
              AppLocalizations.of(context)!.translate('introduction'),
              'مرحباً بك في تطبيق "مدى" لعرض المعلومات الحكومية في السودان. هذه الشروط تحكم استخدام التطبيق.',
              isDarkMode,
              appColors,
            ),

            const SizedBox(height: 20),

            // App Definition Section
            _buildSection(
              context,
              AppLocalizations.of(context)!.translate('app_definition'),
              'يصف "مدى" كمنصة إعلامية تهدف إلى عرض معلومات حول الخدمات والإجراءات الحكومية، وتقديم معلومات عن الجهات المسؤولة، وعرض حالات الطلبات المحدثة.',
              isDarkMode,
              appColors,
            ),

            const SizedBox(height: 20),

            // Important Note Section
            _buildImportantNote(
              context,
              AppLocalizations.of(context)!.translate('important_note'),
              AppLocalizations.of(context)!.translate('app_info_only_note'),
              isDarkMode,
              appColors,
            ),

            const SizedBox(height: 20),

            // Terms of Use Section
            _buildSection(
              context,
              AppLocalizations.of(context)!.translate('terms_of_use'),
              '',
              isDarkMode,
              appColors,
            ),

            const SizedBox(height: 16),

            // Eligibility
            _buildSubSection(
              context,
              AppLocalizations.of(context)!.translate('eligibility'),
              'يجب أن يكون المستخدم بالغًا 18 عامًا أو أكثر، أو بموافقة ولي الأمر لمن هم دون ذلك، وأن يكون مقيمًا في السودان أو مهتمًا بالخدمات الحكومية',
              isDarkMode,
              appColors,
            ),

            const SizedBox(height: 16),

            // Acceptable Use
            _buildSubSection(
              context,
              AppLocalizations.of(context)!.translate('acceptable_use'),
              'الاطلاع على المعلومات وفهم الخطوات',
              isDarkMode,
              appColors,
            ),

            const SizedBox(height: 20),

            // Contact Information
            _buildSection(
              context,
              AppLocalizations.of(context)!.translate('contact_information'),
              'إذا كان لديك أي أسئلة حول هذه الشروط، يرجى التواصل معنا عبر البريد الإلكتروني: support@mada.com',
              isDarkMode,
              appColors,
            ),

            const SizedBox(height: 32),

            // Accept Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(AppLocalizations.of(context)!
                          .translate('terms_accepted')),
                      backgroundColor: greenColor,
                    ),
                  );
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: appColors.getPrimaryColor(isDarkMode),
                  foregroundColor: whiteColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  AppLocalizations.of(context)!.translate('accept_terms'),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, String content,
      bool isDarkMode, AppColors appColors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: appColors.getTextPrimaryColor(isDarkMode),
          ),
        ),
        if (content.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              fontSize: 16,
              color: appColors.getTextSecondaryColor(isDarkMode),
              height: 1.5,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSubSection(BuildContext context, String title, String content,
      bool isDarkMode, AppColors appColors) {
    return Container(
      margin: const EdgeInsets.only(left: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '• $title:',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: appColors.getTextPrimaryColor(isDarkMode),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: TextStyle(
              fontSize: 15,
              color: appColors.getTextSecondaryColor(isDarkMode),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImportantNote(BuildContext context, String title, String content,
      bool isDarkMode, AppColors appColors) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: warningColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: warningColor.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.warning_amber_outlined,
                color: warningColor,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: warningColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              fontSize: 15,
              color: appColors.getTextSecondaryColor(isDarkMode),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
