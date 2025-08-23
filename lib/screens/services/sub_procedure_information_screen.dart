import 'package:flutter/material.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/screens/services/order_success_screen.dart';
import 'package:mada/widgets/custom_button_widget.dart';
import 'package:mada/widgets/dropdown_menu_input_widget.dart';
import 'package:mada/widgets/header_widget.dart';
import 'package:mada/widgets/textfield_input_widget.dart';

import '../../localization/localization_helper.dart';
import '../../theme/app_theme.dart';

class SubProcedureInformationScreen extends StatefulWidget {
  final String mainProcedureCode;
  final String subProcedureCode;
  final String stateCode;

  const SubProcedureInformationScreen({
    super.key,
    required this.mainProcedureCode,
    required this.subProcedureCode,
    required this.stateCode,
  });

  @override
  State<SubProcedureInformationScreen> createState() =>
      _SubProcedureInformationScreenState();
}

class _SubProcedureInformationScreenState
    extends State<SubProcedureInformationScreen> {
  // Sample data structure for questions from backend
  final List<Map<String, dynamic>> questions = [
    {
      'id': '1',
      'question': 'نوع المبنى',
      'type': 'dropdown',
      'options': ['سكني', 'تجاري', 'صناعي', 'مؤسسي'],
      'answer': 'سكني',
      'required': true,
    },
    {
      'id': '2',
      'question': 'عدد الطوابق',
      'type': 'dropdown',
      'options': ['طابق واحد', 'طابقين', 'ثلاثة طوابق', 'أكثر من ثلاثة'],
      'answer': 'طابقين',
      'required': true,
    },
    {
      'id': '3',
      'question': 'مساحة الأرض',
      'type': 'text',
      'answer': '200 متر مربع',
      'required': true,
    },
    {
      'id': '4',
      'question': 'نوع التربة',
      'type': 'dropdown',
      'options': ['تربة طينية', 'تربة رملية', 'تربة صخرية', 'تربة مختلطة'],
      'answer': 'تربة طينية',
      'required': false,
    },
    {
      'id': '5',
      'question': 'ملاحظات إضافية',
      'type': 'text',
      'answer': '',
      'required': false,
    },
  ];

  final Map<String, TextEditingController> _controllers = {};
  final Map<String, String> _answers = {};

  @override
  void initState() {
    super.initState();
    // Initialize controllers and answers
    for (var question in questions) {
      _controllers[question['id']] =
          TextEditingController(text: question['answer']);
      _answers[question['id']] = question['answer'];
    }
  }

  @override
  void dispose() {
    _controllers.values.forEach((controller) => controller.dispose());
    super.dispose();
  }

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
              title: AppLocalizations.of(context)!.translate('sub_procedure_information'),
              subtitle: AppLocalizations.of(context)!.translate('sub_procedure_inquiries'),
              buttonSize: 50,
              iconSize: 40,
              buttonColor: grayColor.withOpacity(0.1),
            ),
            const SizedBox(height: 20),

            // Questions List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: questions.length,
                itemBuilder: (context, index) {
                  final question = questions[index];
                  final questionId = question['id'];
                  final questionType = question['type'];
                  final isRequired = question['required'];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              question['question'],
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color:
                                    appColors.getTextPrimaryColor(isDarkMode),
                              ),
                            ),
                            if (isRequired)
                              Text(
                                ' *',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (questionType == 'dropdown')
                          DropdownMenuInputWidget<String>(
                            hintText: question['answer'],
                            options: List<String>.from(question['options']),
                            selectedValue: _answers[questionId],
                            getDisplayValue: (option) => option,
                            onChanged: (newValue) {
                              setState(() {
                                _answers[questionId] = newValue ?? '';
                              });
                            },
                          )
                        else
                          TextfieldInputWidget(
                            hintText: question['answer'],
                            controller: _controllers[questionId]!,
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Send Button
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              margin: const EdgeInsets.only(bottom: 20),
              child: CustomButtonWidget(
                backgroundColor: appColors.getPrimaryColor(isDarkMode),
                label: AppLocalizations.of(context)!.translate('send'),
                textColor: whiteColor,
                onPressed: () {
                  // Validate required fields
                  bool isValid = true;
                  for (var question in questions) {
                    if (question['required'] == true) {
                      final answer = _answers[question['id']];
                      if (answer == null || answer.isEmpty) {
                        isValid = false;
                        break;
                      }
                    }
                  }

                  if (isValid) {
                    // Navigate to next screen or submit
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OrderSuccessScreen(),
                      ),
                    );
                  } else {
                    // Show error message
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('يرجى ملء جميع الحقول المطلوبة'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
