import 'package:flutter/material.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/widgets/custom_app_bar.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  final List<FAQItem> _faqItems = [
    FAQItem(
      question: 'ما هو تطبيق مدى ؟',
      answer:
          'تطبيق مدى هو منصة إعلامية تهدف إلى عرض معلومات حول الخدمات والإجراءات الحكومية في السودان، وتقديم معلومات عن الجهات المسؤولة، وعرض حالات الطلبات المحدثة.',
    ),
    FAQItem(
      question: 'هل التطبيق مجاني ؟',
      answer:
          'نعم، تطبيق مدى مجاني بالكامل ولا توجد أي رسوم للتحميل أو الاستخدام.',
    ),
    FAQItem(
      question: 'ما هي الخدمات المتوفرة في التطبيق ؟',
      answer:
          'يحتوي التطبيق على مجموعة واسعة من الخدمات الحكومية مثل تراخيص البناء، خدمات الأراضي، خدمات المساحة، استخراج الهوية الوطنية، وجواز السفر.',
    ),
    FAQItem(
      question: 'كيف أبحث عن خدمة معينة؟',
      answer:
          'يمكنك البحث عن الخدمات باستخدام شريط البحث في أعلى الشاشة، أو تصفح الفئات المختلفة للخدمات المتاحة.',
    ),
    FAQItem(
      question: 'هل المعلومات المعروضة دقيقة ومحدثة؟',
      answer:
          'نعم، نحن نحرص على تحديث المعلومات بشكل دوري لضمان دقتها وحداثتها. جميع المعلومات تأتي من مصادر رسمية.',
    ),
    FAQItem(
      question: 'كيف أشارك التطبيق مع الآخرين؟',
      answer:
          'يمكنك مشاركة التطبيق مع الآخرين من خلال زر المشاركة في إعدادات التطبيق، أو إرسال رابط التطبيق مباشرة.',
    ),
    FAQItem(
      question: 'كيف أتواصل مع فريق الدعم ؟',
      answer:
          'يمكنك التواصل مع فريق الدعم عبر البريد الإلكتروني: support@mada.com أو من خلال نموذج الاتصال في التطبيق.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final appColors = AppColors();

    return Scaffold(
      appBar: CustomAppBar(
        titleText: Text(
          AppLocalizations.of(context)!.translate('help_support'),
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
                    '${AppLocalizations.of(context)!.translate('faq')} - ${AppLocalizations.of(context)!.translate('mada')}',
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

            // FAQ Section
            Text(
              AppLocalizations.of(context)!
                  .translate('frequently_asked_questions'),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: appColors.getTextPrimaryColor(isDarkMode),
              ),
            ),

            const SizedBox(height: 16),

            // FAQ Items
            ..._faqItems
                .map((item) => _buildFAQItem(item, isDarkMode, appColors)),

            const SizedBox(height: 24),

            // Contact Support Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: appColors.getCardColor(isDarkMode),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: appColors
                        .getShimmerBaseColor(isDarkMode)
                        .withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.support_agent,
                        color: appColors.getPrimaryColor(isDarkMode),
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        AppLocalizations.of(context)!
                            .translate('need_more_help'),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: appColors.getTextPrimaryColor(isDarkMode),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppLocalizations.of(context)!
                        .translate('contact_support_description'),
                    style: TextStyle(
                      fontSize: 16,
                      color: appColors.getTextSecondaryColor(isDarkMode),
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _contactSupport(context),
                          icon: const Icon(Icons.email),
                          label: Text(AppLocalizations.of(context)!
                              .translate('email_support')),
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                appColors.getPrimaryColor(isDarkMode),
                            foregroundColor: whiteColor,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _openContactForm(context),
                          icon: const Icon(Icons.contact_support),
                          label: Text(AppLocalizations.of(context)!
                              .translate('contact_form')),
                          style: OutlinedButton.styleFrom(
                            foregroundColor:
                                appColors.getPrimaryColor(isDarkMode),
                            side: BorderSide(
                                color: appColors.getPrimaryColor(isDarkMode)),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFAQItem(FAQItem item, bool isDarkMode, AppColors appColors) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: appColors.getCardColor(isDarkMode),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: appColors.getShimmerBaseColor(isDarkMode).withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ExpansionTile(
        title: Text(
          item.question,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: appColors.getTextPrimaryColor(isDarkMode),
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios_outlined,
          color: appColors.getIconColor(isDarkMode),
          size: 16,
        ),
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              item.answer,
              style: TextStyle(
                fontSize: 15,
                color: appColors.getTextSecondaryColor(isDarkMode),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _contactSupport(BuildContext context) {
    // TODO: Implement email support
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text(AppLocalizations.of(context)!.translate('opening_email_app')),
        backgroundColor: infoColor,
      ),
    );
  }

  void _openContactForm(BuildContext context) {
    // TODO: Navigate to contact form
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            AppLocalizations.of(context)!.translate('opening_contact_form')),
        backgroundColor: infoColor,
      ),
    );
  }
}

class FAQItem {
  final String question;
  final String answer;

  FAQItem({
    required this.question,
    required this.answer,
  });
}
