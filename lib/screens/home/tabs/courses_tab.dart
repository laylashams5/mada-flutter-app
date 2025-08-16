import 'package:flutter/material.dart';

import '../../../config/app_config.dart';
import '../../../theme/app_theme.dart';

class CoursesTab extends StatefulWidget {
  const CoursesTab({super.key});

  @override
  State<CoursesTab> createState() => _CoursesTabState();
}

class _CoursesTabState extends State<CoursesTab> {
  String _selectedCategory = 'الكل';
  final TextEditingController _searchController = TextEditingController();
  
  final List<String> _categories = [
    'الكل',
    'Flutter',
    'Dart',
    'Android',
    'iOS',
    'React Native',
    'Xamarin',
    'أساسيات البرمجة',
  ];

  final List<Map<String, dynamic>> _courses = [
    {
      'title': 'Flutter الأساسية',
      'instructor': 'أحمد محمد',
      'duration': '12 ساعة',
      'lessons': 24,
      'rating': 4.8,
      'students': 1250,
      'price': 'مجاني',
      'image': 'flutter_basic',
      'category': 'Flutter',
      'progress': 0.0,
      'isEnrolled': false,
    },
    {
      'title': 'Dart للمبتدئين',
      'instructor': 'سارة أحمد',
      'duration': '8 ساعات',
      'lessons': 16,
      'rating': 4.6,
      'students': 890,
      'price': 'مجاني',
      'image': 'dart_basic',
      'category': 'Dart',
      'progress': 0.0,
      'isEnrolled': false,
    },
    {
      'title': 'Flutter المتقدم',
      'instructor': 'محمد علي',
      'duration': '20 ساعة',
      'lessons': 40,
      'rating': 4.9,
      'students': 650,
      'price': '199 ريال',
      'image': 'flutter_advanced',
      'category': 'Flutter',
      'progress': 0.75,
      'isEnrolled': true,
    },
    {
      'title': 'تطوير تطبيقات Android',
      'instructor': 'فاطمة حسن',
      'duration': '15 ساعة',
      'lessons': 30,
      'rating': 4.7,
      'students': 1100,
      'price': '149 ريال',
      'image': 'android_dev',
      'category': 'Android',
      'progress': 0.0,
      'isEnrolled': false,
    },
    {
      'title': 'React Native الأساسية',
      'instructor': 'علي محمود',
      'duration': '18 ساعة',
      'lessons': 36,
      'rating': 4.5,
      'students': 750,
      'price': '179 ريال',
      'image': 'react_native',
      'category': 'React Native',
      'progress': 0.0,
      'isEnrolled': false,
    },
  ];

  List<Map<String, dynamic>> get _filteredCourses {
    if (_selectedCategory == 'الكل') {
      return _courses;
    }
    return _courses.where((course) => course['category'] == _selectedCategory).toList();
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
                    'الدورات التدريبية',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: textPrimaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'اكتشف مجموعة متنوعة من الدورات لتعلم تطوير تطبيقات الموبايل',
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
                  hintText: 'ابحث عن دورة...',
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
            
            // Categories
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppConfig.defaultPadding),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  final isSelected = _selectedCategory == category;
                  
                  return Container(
                    margin: const EdgeInsets.only(right: 12),
                    child: FilterChip(
                      label: Text(category),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategory = category;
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
            
            // Courses List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: AppConfig.defaultPadding),
                itemCount: _filteredCourses.length,
                itemBuilder: (context, index) {
                  final course = _filteredCourses[index];
                  return _buildCourseCard(context, course);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCourseCard(BuildContext context, Map<String, dynamic> course) {
    final isEnrolled = course['isEnrolled'] as bool;
    final progress = course['progress'] as double;
    
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, '/course-details', arguments: course);
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(AppConfig.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Course Header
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
                      _getCourseIcon(course['category']),
                      color: primaryColor,
                      size: 40,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course['title'],
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'بواسطة ${course['instructor']}',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: textSecondaryColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              size: 16,
                              color: warningColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              course['rating'].toString(),
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '(${course['students']} طالب)',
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
              
              // Course Details
              Row(
                children: [
                  _buildCourseDetail(Icons.timer, course['duration']),
                  const SizedBox(width: 24),
                  _buildCourseDetail(Icons.book, '${course['lessons']} درس'),
                  const SizedBox(width: 24),
                  _buildCourseDetail(Icons.category, course['category']),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Progress Bar (if enrolled)
              if (isEnrolled) ...[
                Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: dividerColor,
                        valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      '${(progress * 100).toInt()}%',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
              
              // Action Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (isEnrolled) {
                      Navigator.pushNamed(context, '/course-details', arguments: course);
                    } else {
                      // Enroll in course
                      _enrollInCourse(course);
                    }
                  },
                  child: Text(
                    isEnrolled ? 'استمر في التعلم' : 'انضم الآن',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCourseDetail(IconData icon, String text) {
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

  IconData _getCourseIcon(String category) {
    switch (category) {
      case 'Flutter':
        return Icons.flutter_dash;
      case 'Dart':
        return Icons.code;
      case 'Android':
        return Icons.android;
      case 'iOS':
        return Icons.phone_iphone;
      case 'React Native':
        return Icons.mobile_friendly;
      case 'Xamarin':
        return Icons.phone_android;
      case 'أساسيات البرمجة':
        return Icons.computer;
      default:
        return Icons.school;
    }
  }

  void _enrollInCourse(Map<String, dynamic> course) {
    setState(() {
      course['isEnrolled'] = true;
      course['progress'] = 0.0;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم الانضمام إلى دورة ${course['title']} بنجاح!'),
        backgroundColor: successColor,
      ),
    );
  }
} 