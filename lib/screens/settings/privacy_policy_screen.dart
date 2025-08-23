import 'package:flutter/material.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/widgets/custom_app_bar.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final appColors = AppColors();
    
    return Scaffold(
      appBar: CustomAppBar(
        titleText: Text(
          AppLocalizations.of(context)!.translate('privacy_policy'),
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            fontFamily:
                Theme.of(context).brightness == Brightness.dark ? 'Tajawal' : 'Cairo',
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
                    '${AppLocalizations.of(context)!.translate('privacy_policy')} - ${AppLocalizations.of(context)!.translate('mada')}',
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
              'مرحباً بك في تطبيق "مدى". نحن ملتزمون بحماية خصوصيتك وأمان معلوماتك الشخصية. تشرح هذه السياسة كيفية جمع واستخدام وحماية معلوماتك.',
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
            
            // Information We Collect Section
            _buildSection(
              context,
              AppLocalizations.of(context)!.translate('information_we_collect'),
              '',
              isDarkMode,
              appColors,
            ),
            
            const SizedBox(height: 16),
            
            // Personal Information
            _buildSubSection(
              context,
              AppLocalizations.of(context)!.translate('personal_information'),
              'قد تشمل الاسم الكامل، رقم الهاتف المحمول، البريد الإلكتروني، الولاية/المنطقة الجغرافية، وتفضيلات الخدمات المعروضة.',
              isDarkMode,
              appColors,
            ),
            
            const SizedBox(height: 16),
            
            // Usage Information
            _buildSubSection(
              context,
              AppLocalizations.of(context)!.translate('usage_information'),
              'تشمل الخدمات التي تم استعراضها، أوقات وتواريخ الاستخدام، نوع الجهاز ونظام التشغيل، عنوان IP (بشكل مجهول)، وبيانات التنقل داخل التطبيق.',
              isDarkMode,
              appColors,
            ),
            
            const SizedBox(height: 20),
            
            // How We Use Information Section
            _buildSection(
              context,
              AppLocalizations.of(context)!.translate('how_we_use_information'),
              'تستخدم المعلومات لتقديم وتحسين خدمات التطبيق، تخصيص المحتوى، وإرسال تحديثات حول الخدمات الحكومية الجديدة.',
              isDarkMode,
              appColors,
            ),
            
            const SizedBox(height: 20),
            
            // Data Protection Section
            _buildSection(
              context,
              AppLocalizations.of(context)!.translate('data_protection'),
              'نحن نستخدم تقنيات تشفير متقدمة لحماية معلوماتك الشخصية. لا نشارك معلوماتك مع أطراف ثالثة دون موافقتك الصريحة.',
              isDarkMode,
              appColors,
            ),
            
            const SizedBox(height: 20),
            
            // Your Rights Section
            _buildSection(
              context,
              AppLocalizations.of(context)!.translate('your_rights'),
              'لديك الحق في الوصول إلى معلوماتك الشخصية، وتحديثها، أو حذفها في أي وقت. يمكنك أيضاً إلغاء الاشتراك في الرسائل الإعلانية.',
              isDarkMode,
              appColors,
            ),
            
            const SizedBox(height: 20),
            
            // Contact Information
            _buildSection(
              context,
              AppLocalizations.of(context)!.translate('contact_information'),
              'إذا كان لديك أي أسئلة حول سياسة الخصوصية، يرجى التواصل معنا عبر البريد الإلكتروني: privacy@mada.com',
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
                      content: Text(AppLocalizations.of(context)!.translate('privacy_policy_accepted')),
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
                  AppLocalizations.of(context)!.translate('accept_privacy_policy'),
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
  
  Widget _buildSection(BuildContext context, String title, String content, bool isDarkMode, AppColors appColors) {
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
  
  Widget _buildSubSection(BuildContext context, String title, String content, bool isDarkMode, AppColors appColors) {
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
  
  Widget _buildImportantNote(BuildContext context, String title, String content, bool isDarkMode, AppColors appColors) {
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