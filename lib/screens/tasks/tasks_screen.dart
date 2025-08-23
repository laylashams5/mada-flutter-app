import 'package:flutter/material.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/widgets/header_widget.dart';

import '../../localization/localization_helper.dart';
import '../../theme/app_theme.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  String selectedFilter = 'all'; // all, in_progress, completed
  Set<int> expandedTasks = {}; // Track which tasks are expanded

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
        color: isDarkMode ? appColors.getCardColor(isDarkMode) : whiteColor,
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
            // Main Content Card
            Expanded(
              child: Container(
                child: Column(
                  children: [
                    // My Tasks Header
                    HeaderWidget(
                      onNavigationTap: () {
                        Navigator.pop(context);
                      },
                      title:
                          AppLocalizations.of(context)!.translate('my_tasks'),
                      subtitle: AppLocalizations.of(context)!
                          .translate('tasks_assigned_to_me'),
                      buttonSize: 50,
                      iconSize: 40,
                      buttonColor: grayColor.withOpacity(0.1),
                    ),

                    // Filter Buttons
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          _buildFilterButton(
                              'all', 'الكل', isDarkMode, appColors),
                          const SizedBox(width: 12),
                          _buildFilterButton('in_progress', 'قيد المعالجة',
                              isDarkMode, appColors),
                          const SizedBox(width: 12),
                          _buildFilterButton(
                              'completed', 'مكتمل', isDarkMode, appColors),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Table Header
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 16),
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: isDarkMode
                            ? appColors.getShimmerBaseColor(isDarkMode)
                            : lightgreyColor.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          // Task ID
                          Expanded(
                            flex: 2,
                            child: Text(
                              AppLocalizations.of(context)!
                                  .translate('task_id'),
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isDarkMode
                                    ? appColors.getTextPrimaryColor(isDarkMode)
                                    : blackColor,
                              ),
                            ),
                          ),

                          // Task
                          Expanded(
                            flex: 2,
                            child: Text(
                              AppLocalizations.of(context)!.translate('task'),
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isDarkMode
                                    ? appColors.getTextPrimaryColor(isDarkMode)
                                    : blackColor,
                              ),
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
                                color: isDarkMode
                                    ? appColors.getTextPrimaryColor(isDarkMode)
                                    : blackColor,
                              ),
                            ),
                          ),

                          // Responsible
                          Expanded(
                            flex: 2,
                            child: Text(
                              AppLocalizations.of(context)!
                                  .translate('responsible'),
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isDarkMode
                                    ? appColors.getTextPrimaryColor(isDarkMode)
                                    : blackColor,
                              ),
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
                                color: isDarkMode
                                    ? appColors.getTextPrimaryColor(isDarkMode)
                                    : blackColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Tasks List
                    Expanded(
                      child: _buildTasksList(isDarkMode, appColors),
                    ),
                  ],
                ),
              ),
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
                : isDarkMode
                    ? appColors.getTextPrimaryColor(isDarkMode)
                    : blackColor,
          ),
        ),
      ),
    );
  }

  Widget _buildTasksList(bool isDarkMode, AppColors appColors) {
    final allTasks = [
      {
        'id': '01.05.00.01',
        'description': 'مراجعة المخططات المعمارية',
        'status': 'completed',
        'responsible': 'على',
        'notes':
            'ملاحظات مهمة: يجب مراجعة جميع المخططات المعمارية بعناية والتأكد من تطابقها مع المواصفات المطلوبة. تأكد من وجود جميع التفاصيل المطلوبة قبل الموافقة النهائية.',
        'hasSubTasks': true,
        'subTasks': [
          {
            'id': '01.05.00.01',
            'description': 'مراجعة المخططات المعمارية',
            'status': 'completed',
            'responsible': 'على',
            'notes':
                'ملاحظات المهمة الفرعية: تم مراجعة المخططات الأساسية والتأكد من صحة الأبعاد.'
          },
          {
            'id': '01.05.00.01',
            'description': 'مراجعة المخططات المعمارية',
            'status': 'completed',
            'responsible': 'على',
            'notes':
                'ملاحظات المهمة الفرعية: تم التحقق من تفاصيل الإنشاءات والمواد المستخدمة.'
          },
        ],
      },
      {
        'id': '01.05.00.01',
        'description': 'مراجعة المخططات المعمارية',
        'status': 'completed',
        'responsible': 'على',
        'notes':
            'ملاحظات إضافية: هذه المهمة تتطلب تنسيق مع قسم الهندسة المعمارية. تأكد من إكمال جميع المراجعات قبل الانتقال للمرحلة التالية.',
        'hasSubTasks': true,
        'subTasks': [
          {
            'id': '01.05.00.01',
            'description': 'مراجعة المخططات المعمارية',
            'status': 'completed',
            'responsible': 'على',
            'notes':
                'ملاحظات المهمة الفرعية: تم إعداد التقرير النهائي ورفعه للإدارة.'
          },
          {
            'id': '01.05.00.01',
            'description': 'مراجعة المخططات المعمارية',
            'status': 'completed',
            'responsible': 'على',
            'notes':
                'ملاحظات المهمة الفرعية: تم التواصل مع جميع الأطراف المعنية.'
          },
        ],
      },
      {
        'id': '01.05.00.01',
        'description': 'إعداد التقارير النهائية',
        'status': 'in_progress',
        'responsible': 'على',
        'notes': 'مهمة قيد التنفيذ: العمل جارٍ على إعداد التقارير النهائية.',
        'hasSubTasks': false,
      },
    ];

    // Filter tasks based on selected filter
    final filteredTasks = allTasks.where((task) {
      if (selectedFilter == 'all') return true;
      if (selectedFilter == 'completed') return task['status'] == 'completed';
      if (selectedFilter == 'in_progress')
        return task['status'] == 'in_progress';
      return true;
    }).toList();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          // Table Rows
          Expanded(
            child: ListView.builder(
              itemCount: filteredTasks.length,
              itemBuilder: (context, index) {
                final task = filteredTasks[index];
                return Column(
                  children: [
                    _buildTaskItem(task, isDarkMode, appColors, index),
                    if (task['hasSubTasks'] == true &&
                        expandedTasks.contains(index))
                      ...List.generate(
                        (task['subTasks'] as List?)?.length ?? 0,
                        (subIndex) => _buildTaskItem(
                          (task['subTasks'] as List?)?[subIndex] ?? {},
                          isDarkMode,
                          appColors,
                          index,
                          isSubTask: true,
                        ),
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

  Widget _buildTaskItem(Map<String, dynamic> task, bool isDarkMode,
      AppColors appColors, int parentIndex,
      {bool isSubTask = false}) {
    final statusColor =
        task['status'] == 'completed' ? Colors.green : Colors.orange;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 12),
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

          // Task
          Expanded(
            flex: 2,
            child: Row(
              children: [
                // Task Description
                Expanded(
                  child: Text(
                    isSubTask
                        ? '  ${task['description']}'
                        : task['description'],
                    style: TextStyle(
                      fontSize: 14,
                      color: appColors.getTextPrimaryColor(isDarkMode),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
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
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: appColors.getTextSecondaryColor(isDarkMode),
              ),
            ),
          ),

          // Notes
          Expanded(
              flex: 2,
              child: Row(children: [
                // Task Type Icon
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
                if (!isSubTask)
                  GestureDetector(
                    onTap: () => _toggleTaskExpansion(parentIndex),
                    child: Icon(
                      expandedTasks.contains(parentIndex)
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      color: appColors.getIconColor(isDarkMode),
                      size: 25,
                    ),
                  ),
              ])),
        ],
      ),
    );
  }
}
