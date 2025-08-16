import 'package:flutter/material.dart';

import '../../../config/app_config.dart';
import '../../../theme/app_theme.dart';

class ProjectsTab extends StatefulWidget {
  const ProjectsTab({super.key});

  @override
  State<ProjectsTab> createState() => _ProjectsTabState();
}

class _ProjectsTabState extends State<ProjectsTab> {
  String _selectedStatus = 'الكل';
  final TextEditingController _searchController = TextEditingController();
  
  final List<String> _statuses = [
    'الكل',
    'قيد التطوير',
    'مكتمل',
    'معلق',
    'ملغي',
  ];

  final List<Map<String, dynamic>> _projects = [
    {
      'id': '1',
      'title': 'تطبيق إدارة المهام',
      'description': 'تطبيق Flutter لإدارة المهام اليومية مع قاعدة بيانات SQLite',
      'category': 'Flutter',
      'status': 'مكتمل',
      'progress': 100,
      'startDate': '2024-01-15',
      'endDate': '2024-03-20',
      'technologies': ['Flutter', 'Dart', 'SQLite', 'Provider'],
      'image': 'task_app',
      'isPublic': true,
      'likes': 45,
      'comments': 12,
    },
    {
      'id': '2',
      'title': 'تطبيق المطعم',
      'description': 'تطبيق طلب الطعام مع نظام دفع إلكتروني',
      'category': 'React Native',
      'status': 'قيد التطوير',
      'progress': 65,
      'startDate': '2024-02-01',
      'endDate': '2024-05-15',
      'technologies': ['React Native', 'JavaScript', 'Firebase', 'Stripe'],
      'image': 'restaurant_app',
      'isPublic': true,
      'likes': 23,
      'comments': 8,
    },
    {
      'id': '3',
      'title': 'تطبيق اللياقة البدنية',
      'description': 'تطبيق لتتبع التمارين الرياضية والسعرات الحرارية',
      'category': 'Android Native',
      'status': 'قيد التطوير',
      'progress': 35,
      'startDate': '2024-03-01',
      'endDate': '2024-06-30',
      'technologies': ['Kotlin', 'Android SDK', 'Room Database', 'MVVM'],
      'image': 'fitness_app',
      'isPublic': false,
      'likes': 0,
      'comments': 0,
    },
    {
      'id': '4',
      'title': 'تطبيق الطقس',
      'description': 'تطبيق عرض الطقس مع خرائط تفاعلية',
      'category': 'Flutter',
      'status': 'معلق',
      'progress': 20,
      'startDate': '2024-01-20',
      'endDate': '2024-04-15',
      'technologies': ['Flutter', 'Dart', 'HTTP', 'Maps'],
      'image': 'weather_app',
      'isPublic': true,
      'likes': 15,
      'comments': 5,
    },
    {
      'id': '5',
      'title': 'تطبيق المحفظة الإلكترونية',
      'description': 'تطبيق لإدارة الميزانية والمصروفات',
      'category': 'iOS Native',
      'status': 'قيد التطوير',
      'progress': 80,
      'startDate': '2024-02-15',
      'endDate': '2024-04-30',
      'technologies': ['Swift', 'iOS SDK', 'Core Data', 'Core Animation'],
      'image': 'wallet_app',
      'isPublic': false,
      'likes': 0,
      'comments': 0,
    },
  ];

  List<Map<String, dynamic>> get _filteredProjects {
    if (_selectedStatus == 'الكل') {
      return _projects;
    }
    return _projects.where((project) => project['status'] == _selectedStatus).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(AppConfig.defaultPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'المشاريع',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: textPrimaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'أدارة مشاريعك وتطوير تطبيقات الموبايل',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: textSecondaryColor,
                    ),
                  ),
                ],
              ),
            ),
            
            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppConfig.defaultPadding),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'ابحث عن مشروع...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.filter_list),
                    onPressed: () {
                      // Show filter options
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: surfaceColor,
                ),
                onChanged: (value) {
                  setState(() {
                    // Implement search functionality
                  });
                },
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Status Filters
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppConfig.defaultPadding),
                itemCount: _statuses.length,
                itemBuilder: (context, index) {
                  final status = _statuses[index];
                  final isSelected = _selectedStatus == status;
                  
                  return Container(
                    margin: const EdgeInsets.only(right: 12),
                    child: FilterChip(
                      label: Text(status),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          _selectedStatus = status;
                        });
                      },
                      selectedColor: primaryColor.withOpacity(0.2),
                      checkmarkColor: primaryColor,
                      labelStyle: TextStyle(
                        color: isSelected ? primaryColor : textSecondaryColor,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  );
                },
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Projects List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: AppConfig.defaultPadding),
                itemCount: _filteredProjects.length,
                itemBuilder: (context, index) {
                  final project = _filteredProjects[index];
                  return _buildProjectCard(context, project);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectCard(BuildContext context, Map<String, dynamic> project) {
    final status = project['status'] as String;
    final progress = project['progress'] as int;
    final isPublic = project['isPublic'] as bool;
    
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, '/project-details', arguments: project);
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(AppConfig.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Project Header
              Row(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      _getProjectIcon(project['category']),
                      color: primaryColor,
                      size: 40,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                project['title'],
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: _getStatusColor(status).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: _getStatusColor(status),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                status,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: _getStatusColor(status),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          project['description'],
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: textSecondaryColor,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(
                              Icons.category,
                              size: 16,
                              color: textSecondaryColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              project['category'],
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: textSecondaryColor,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Icon(
                              Icons.visibility,
                              size: 16,
                              color: textSecondaryColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              isPublic ? 'عام' : 'خاص',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: textSecondaryColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Technologies
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: (project['technologies'] as List<String>).map((tech) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      tech,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }).toList(),
              ),
              
              const SizedBox(height: 16),
              
              // Progress and Dates
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'التقدم: $progress%',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        LinearProgressIndicator(
                          value: progress / 100,
                          backgroundColor: dividerColor,
                          valueColor: AlwaysStoppedAnimation<Color>(_getStatusColor(status)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'تاريخ البداية: ${project['startDate']}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: textSecondaryColor,
                        ),
                      ),
                      Text(
                        'تاريخ الانتهاء: ${project['endDate']}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: textSecondaryColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(context, '/project-details', arguments: project);
                      },
                      icon: const Icon(Icons.visibility),
                      label: const Text('عرض التفاصيل'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(context, '/edit-project', arguments: project);
                      },
                      icon: const Icon(Icons.edit),
                      label: const Text('تعديل'),
                    ),
                  ),
                ],
              ),
              
              // Public Project Stats
              if (isPublic) ...[
                const SizedBox(height: 16),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem(Icons.thumb_up, '${project['likes']}'),
                    _buildStatItem(Icons.comment, '${project['comments']}'),
                    _buildStatItem(Icons.share, 'مشاركة'),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(
          icon,
          size: 16,
          color: textSecondaryColor,
        ),
        const SizedBox(width: 4),
        Text(
          text,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: textSecondaryColor,
          ),
        ),
      ],
    );
  }

  IconData _getProjectIcon(String category) {
    switch (category) {
      case 'Flutter':
        return Icons.flutter_dash;
      case 'React Native':
        return Icons.mobile_friendly;
      case 'Android Native':
        return Icons.android;
      case 'iOS Native':
        return Icons.phone_iphone;
      case 'Xamarin':
        return Icons.phone_android;
      default:
        return Icons.work;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'مكتمل':
        return successColor;
      case 'قيد التطوير':
        return primaryColor;
      case 'معلق':
        return warningColor;
      case 'ملغي':
        return errorColor;
      default:
        return textSecondaryColor;
    }
  }
} 