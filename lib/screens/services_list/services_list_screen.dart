import 'package:flutter/material.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/widgets/header_widget.dart';

import '../../localization/localization_helper.dart';
import '../../theme/app_theme.dart';

class ServicesListScreen extends StatefulWidget {
  const ServicesListScreen({super.key});

  @override
  State<ServicesListScreen> createState() => _ServicesListScreenState();
}

class _ServicesListScreenState extends State<ServicesListScreen> {
  String selectedFilter = 'all'; // all, in_progress, completed
  bool isManager = true; // This should come from user role/authentication
  Set<int> expandedTasks = {}; // Track which tasks are expanded

  @override
  void initState() {
    super.initState();
    // TODO: Get user role from authentication service
    // isManager = AuthService.getUserRole() == 'manager';
  }

  void _toggleTaskExpansion(int taskIndex) {
    setState(() {
      if (expandedTasks.contains(taskIndex)) {
        expandedTasks.remove(taskIndex);
      } else {
        expandedTasks.add(taskIndex);
      }
    });
  }

  void _showNotesModal(BuildContext context, Map<String, dynamic> task) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: withoutColor,
      builder: (context) => _buildNotesModal(context, task),
    );
  }

  Widget _buildNotesModal(BuildContext context, Map<String, dynamic> task) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final appColors = AppColors();

    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: BoxDecoration(
        color: isDarkMode ? blackColor: whiteColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          // Header with close button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isDarkMode
                      ? appColors.getBorderColor(isDarkMode)
                      : grayColor.withOpacity(0.3),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppLocalizations.of(context)!.translate('notes'),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode
                        ? appColors.getTextPrimaryColor(isDarkMode)
                        : blackColor,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: grayColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.close,
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Notes content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Text(
                  task['notes'] ??
                      AppLocalizations.of(context)!.translate('no_notes'),
                  style: TextStyle(
                    fontSize: 16,
                    color: isDarkMode
                        ? appColors.getTextPrimaryColor(isDarkMode)
                        : blackColor,
                    height: 1.5,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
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
              title: isManager
                  ? AppLocalizations.of(context)!.translate('tasks_list')
                  : AppLocalizations.of(context)!.translate('my_procedures'),
              subtitle: isManager
                  ? AppLocalizations.of(context)!.translate('procedure_01_05_00_01')
                  : AppLocalizations.of(context)!.translate('procedures_table_description'),
              buttonSize: 50,
              iconSize: 40,
              buttonColor: grayColor.withOpacity(0.1),
            ),
            // Filter Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  _buildFilterButton('all', 'الكل', isDarkMode, appColors),
                  const SizedBox(width: 12),
                  _buildFilterButton(
                      'in_progress', 'قيد المعالجة', isDarkMode, appColors),
                  const SizedBox(width: 12),
                  _buildFilterButton(
                      'completed', 'مكتمل', isDarkMode, appColors),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Content List
            Expanded(
              child: isManager
                  ? _buildTasksList(isDarkMode, isArabic, appColors)
                  : _buildProceduresList(isDarkMode, isArabic, appColors),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButton(
      String filter, String label, bool isDarkMode, AppColors appColors) {
    final isSelected = selectedFilter == filter;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = filter;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? appColors.getPrimaryColor(isDarkMode)
              : grayColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isSelected
                ? whiteColor
                : appColors.getTextSecondaryColor(isDarkMode),
          ),
        ),
      ),
    );
  }

  Widget _buildProceduresList(
      bool isDarkMode, bool isArabic, AppColors appColors) {
    final allProcedures = [
      {
        'id': '01.05.00.01',
        'procedure': 'اجراء 1',
        'status': 'completed',
        'date': '03 - 07 - 2025',
      },
      {
        'id': '01.05.00.01',
        'procedure': 'اجراء 2',
        'status': 'in_progress',
        'date': '03 - 07 - 2025',
      },
      {
        'id': '01.05.00.01',
        'procedure': 'اجراء 3',
        'status': 'in_progress',
        'date': '03 - 07 - 2025',
      },
      {
        'id': '01.05.00.01',
        'procedure': 'اجراء 4',
        'status': 'completed',
        'date': '02 - 07 - 2025',
      },
    ];

    // Filter procedures based on selected filter
    final filteredProcedures = allProcedures.where((procedure) {
      if (selectedFilter == 'all') return true;
      if (selectedFilter == 'completed') return procedure['status'] == 'completed';
      if (selectedFilter == 'in_progress') return procedure['status'] == 'in_progress';
      return true;
    }).toList();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          // Table Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isDarkMode
                  ? appColors.getShimmerBaseColor(isDarkMode)
                  : grayColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    AppLocalizations.of(context)!.translate('procedure_id'),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: appColors.getTextPrimaryColor(isDarkMode),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    AppLocalizations.of(context)!.translate('procedure'),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: appColors.getTextPrimaryColor(isDarkMode),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    AppLocalizations.of(context)!.translate('status'),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: appColors.getTextPrimaryColor(isDarkMode),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    AppLocalizations.of(context)!.translate('date'),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: appColors.getTextPrimaryColor(isDarkMode),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Table Rows
          Expanded(
            child: ListView.builder(
              itemCount: filteredProcedures.length,
              itemBuilder: (context, index) {
                final procedure = filteredProcedures[index];
                return _buildProcedureRow(procedure, isDarkMode, appColors);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProcedureRow(
      Map<String, dynamic> procedure, bool isDarkMode, AppColors appColors) {
    final statusColor =
        procedure['status'] == 'completed' ? Colors.green : Colors.orange;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              procedure['id'],
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: appColors.getPrimaryColor(isDarkMode),
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              procedure['procedure'],
              style: TextStyle(
                fontSize: 14,
                color: appColors.getTextPrimaryColor(isDarkMode),
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 3,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  procedure['status'] == 'completed'
                      ? AppLocalizations.of(context)!.translate('completed')
                      : AppLocalizations.of(context)!.translate('in_progress'),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              procedure['date'],
              style: TextStyle(
                fontSize: 12,
                color: appColors.getTextSecondaryColor(isDarkMode),
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTasksList(bool isDarkMode, bool isArabic, AppColors appColors) {
    final allTasks = [
      {
        'id': '01.05.00.01',
        'task': 'مهمة 1',
        'status': 'completed',
        'responsible': 'على',
        'hasSubTasks': true,
        'notes':
            'هذه ملاحظات مفصلة للمهمة الأولى. تحتوي على معلومات مهمة حول متطلبات المهمة والخطوات المطلوبة لإنجازها. يجب مراجعة جميع التفاصيل بعناية قبل البدء في التنفيذ.',
        'subTasks': [
          {
            'id': '01.05.00.01',
            'task': 'مهمة فرعية 1',
            'status': 'completed',
            'responsible': 'على',
            'notes':
                'ملاحظات المهمة الفرعية الأولى: مراجعة المخططات والتأكد من صحة المواصفات.'
          },
          {
            'id': '01.05.00.01',
            'task': 'مهمة فرعية 2',
            'status': 'completed',
            'responsible': 'على',
            'notes':
                'ملاحظات المهمة الفرعية الثانية: إعداد التقارير النهائية وتوثيق النتائج.'
          },
        ],
      },
      {
        'id': '01.05.00.01',
        'task': 'مهمة 2',
        'status': 'in_progress',
        'responsible': 'على',
        'hasSubTasks': true,
        'notes':
            'ملاحظات المهمة الثانية: هذه مهمة معقدة تتطلب تنسيق مع عدة أقسام. يجب إكمال المرحلة الأولى قبل الانتقال للمرحلة التالية.',
        'subTasks': [
          {
            'id': '01.05.00.01',
            'task': 'مهمة فرعية 1',
            'status': 'in_progress',
            'responsible': 'على',
            'notes':
                'ملاحظات المهمة الفرعية: العمل جارٍ على تحليل البيانات الأولية.'
          },
          {
            'id': '01.05.00.01',
            'task': 'مهمة فرعية 2',
            'status': 'in_progress',
            'responsible': 'على',
            'notes':
                'ملاحظات المهمة الفرعية: في انتظار الموافقة من الإدارة العليا.'
          },
          {
            'id': '01.05.00.01',
            'task': 'مهمة فرعية 3',
            'status': 'in_progress',
            'responsible': 'على',
            'notes':
                'ملاحظات المهمة الفرعية: تم البدء في إعداد العرض التقديمي.'
          },
        ],
      },
      {
        'id': '01.05.00.01',
        'task': 'مهمة 3',
        'status': 'completed',
        'responsible': 'على',
        'hasSubTasks': false,
        'notes': 'مهمة بسيطة تم إنجازها بنجاح.',
      },
    ];

    // Filter tasks based on selected filter
    final filteredTasks = allTasks.where((task) {
      if (selectedFilter == 'all') return true;
      if (selectedFilter == 'completed') return task['status'] == 'completed';
      if (selectedFilter == 'in_progress') return task['status'] == 'in_progress';
      return true;
    }).toList();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          // Table Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isDarkMode
                  ? appColors.getShimmerBaseColor(isDarkMode)
                  : grayColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                // Task ID
                Expanded(
                  flex: 2,
                  child: Text(
                    AppLocalizations.of(context)!.translate('task_id'),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: appColors.getTextPrimaryColor(isDarkMode),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                
                // Task
                Expanded(
                  flex: 3,
                  child: Text(
                    AppLocalizations.of(context)!.translate('task'),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: appColors.getTextPrimaryColor(isDarkMode),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                
                // Status
                Expanded(
                  flex: 2,
                  child: Text(
                    AppLocalizations.of(context)!.translate('status'),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: appColors.getTextPrimaryColor(isDarkMode),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                
                // Responsible
                Expanded(
                  flex: 2,
                  child: Text(
                    AppLocalizations.of(context)!.translate('responsible'),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: appColors.getTextPrimaryColor(isDarkMode),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                
                // Notes
                Expanded(
                  flex: 2,
                  child: Text(
                    AppLocalizations.of(context)!.translate('notes'),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: appColors.getTextPrimaryColor(isDarkMode),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Table Rows
          Expanded(
            child: ListView.builder(
              itemCount: filteredTasks.length,
              itemBuilder: (context, index) {
                final task = filteredTasks[index];
                return Column(
                  children: [
                    _buildTaskRow(task, isDarkMode, appColors, false, index),
                    if (task['hasSubTasks'] == true &&
                        expandedTasks.contains(index))
                      ...List.generate(
                        (task['subTasks'] as List?)?.length ?? 0,
                        (subIndex) => _buildTaskRow(
                            (task['subTasks'] as List?)?[subIndex] ?? {},
                            isDarkMode,
                            appColors,
                            true,
                            index),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskRow(Map<String, dynamic> task, bool isDarkMode,
      AppColors appColors, bool isSubTask,
      [int? taskIndex]) {
    final statusColor =
        task['status'] == 'completed' ? Colors.green : Colors.orange;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // Task ID
          Expanded(
            flex: 2,
            child: Text(
              task['id'],
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: appColors.getPrimaryColor(isDarkMode),
              ),
              textAlign: TextAlign.center,
            ),
          ),

          // Task Description
          Expanded(
            flex: 2,
            child: Text(
              isSubTask ? '  ${task['task']}' : task['task'],
              style: TextStyle(
                fontSize: 12,
                color: appColors.getTextPrimaryColor(isDarkMode),
              ),
              textAlign: TextAlign.center,
            ),
          ),

          // Status
          Expanded(
            flex: 2,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  task['status'] == 'completed'
                      ? AppLocalizations.of(context)!.translate('completed')
                      : AppLocalizations.of(context)!.translate('in_progress'),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ),
            ),
          ),

          // Responsible
          Expanded(
            flex: 2,
            child: Text(
              task['responsible'],
              style: TextStyle(
                fontSize: 12,
                color: appColors.getTextSecondaryColor(isDarkMode),
              ),
              textAlign: TextAlign.center,
            ),
          ),

          // Task Icons
          Expanded(
            flex: 2,
            child: Row(
              children: [
                // Task Type Icon (teal calendar icon)
                GestureDetector(
                  onTap: () => _showNotesModal(context, task),
                  child: Icon(
                    Icons.assignment_outlined,
                    color: appColors.getPrimaryColor(isDarkMode),
                    size: 25,
                  ),
                ),
                const SizedBox(width: 8),
                // Expand/Collapse Icon for parent tasks
                if (!isSubTask && taskIndex != null)
                  GestureDetector(
                    onTap: () => _toggleTaskExpansion(taskIndex),
                    child: Icon(
                      expandedTasks.contains(taskIndex)
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      color: appColors.getIconColor(isDarkMode),
                      size: 25,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
