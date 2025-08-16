import 'package:flutter/material.dart';

import '../../../config/app_config.dart';
import '../../../theme/app_theme.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  final Map<String, dynamic> _user = {
    'name': 'أحمد محمد',
    'username': 'ahmed_dev',
    'email': 'ahmed@example.com',
    'phone': '+966501234567',
    'bio': 'مطور تطبيقات موبايل متخصص في Flutter و React Native',
    'location': 'الرياض، المملكة العربية السعودية',
    'joinDate': 'يناير 2023',
    'avatar': 'أ',
    'isVerified': true,
    'followers': 156,
    'following': 89,
    'projects': 12,
    'courses': 8,
    'certificates': 5,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Profile Header
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      primaryColor,
                      primaryColor.withOpacity(0.8),
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(AppConfig.defaultPadding),
                    child: Column(
                      children: [
                        // Avatar and Edit Button
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              onPressed: () {
                                // Navigate to settings
                                Navigator.pushNamed(context, '/settings');
                              },
                              icon: const Icon(
                                Icons.settings,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                // Navigate to edit profile
                                Navigator.pushNamed(context, '/edit-profile');
                              },
                              icon: const Icon(
                                Icons.edit,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Avatar
                        Stack(
                          children: [
                            CircleAvatar(
                              radius: 60,
                              backgroundColor: Colors.white,
                              child: Text(
                                _user['avatar'],
                                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                                  color: primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            if (_user['isVerified'])
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: successColor,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.verified,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // User Info
                        Text(
                          _user['name'],
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '@${_user['username']}',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _user['bio'],
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.white.withOpacity(0.9),
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.location_on,
                              color: Colors.white.withOpacity(0.9),
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _user['location'],
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Stats
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildStatItem('المشاريع', _user['projects'].toString()),
                            _buildStatItem('الدورات', _user['courses'].toString()),
                            _buildStatItem('الشهادات', _user['certificates'].toString()),
                          ],
                        ),
                        
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
              
              // Profile Actions
              Padding(
                padding: const EdgeInsets.all(AppConfig.defaultPadding),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pushNamed(context, '/edit-profile');
                        },
                        icon: const Icon(Icons.edit),
                        label: const Text('تعديل الملف الشخصي'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pushNamed(context, '/share-profile');
                        },
                        icon: const Icon(Icons.share),
                        label: const Text('مشاركة'),
                      ),
                    ),
                  ],
                ),
              ),
              
              // Menu Items
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppConfig.defaultPadding),
                child: Column(
                  children: [
                    _buildMenuItem(
                      context,
                      'المشاريع الشخصية',
                      Icons.work,
                      () {
                        Navigator.pushNamed(context, '/my-projects');
                      },
                    ),
                    _buildMenuItem(
                      context,
                      'الدورات المسجلة',
                      Icons.school,
                      () {
                        Navigator.pushNamed(context, '/my-courses');
                      },
                    ),
                    _buildMenuItem(
                      context,
                      'الشهادات',
                      Icons.verified,
                      () {
                        Navigator.pushNamed(context, '/certificates');
                      },
                    ),
                    _buildMenuItem(
                      context,
                      'المعرض',
                      Icons.photo_library,
                      () {
                        Navigator.pushNamed(context, '/gallery');
                      },
                    ),
                    _buildMenuItem(
                      context,
                      'الإنجازات',
                      Icons.emoji_events,
                      () {
                        Navigator.pushNamed(context, '/achievements');
                      },
                    ),
                    _buildMenuItem(
                      context,
                      'المفضلة',
                      Icons.favorite,
                      () {
                        Navigator.pushNamed(context, '/favorites');
                      },
                    ),
                    _buildMenuItem(
                      context,
                      'المجتمع',
                      Icons.group,
                      () {
                        Navigator.pushNamed(context, '/community');
                      },
                    ),
                    _buildMenuItem(
                      context,
                      'المساعدة والدعم',
                      Icons.help,
                      () {
                        Navigator.pushNamed(context, '/help-support');
                      },
                    ),
                    _buildMenuItem(
                      context,
                      'الإعدادات',
                      Icons.settings,
                      () {
                        Navigator.pushNamed(context, '/settings');
                      },
                    ),
                    _buildMenuItem(
                      context,
                      'حول التطبيق',
                      Icons.info,
                      () {
                        Navigator.pushNamed(context, '/about');
                      },
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Logout Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppConfig.defaultPadding),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _showLogoutDialog(context);
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: errorColor,
                      side: BorderSide(color: errorColor),
                    ),
                    icon: const Icon(Icons.logout),
                    label: const Text('تسجيل الخروج'),
                  ),
                ),
              ),
              
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.white.withOpacity(0.9),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: primaryColor,
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: textLightColor,
        ),
        onTap: onTap,
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('تسجيل الخروج'),
          content: const Text('هل أنت متأكد من أنك تريد تسجيل الخروج؟'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Perform logout
                Navigator.pushReplacementNamed(context, '/login');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: errorColor,
              ),
              child: const Text('تسجيل الخروج'),
            ),
          ],
        );
      },
    );
  }
} 