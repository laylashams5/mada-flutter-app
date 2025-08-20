import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../localization/localization_helper.dart';
import '../../theme/app_theme.dart';
import '../home/navbar_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentImageIndex = 0;

  final List<String> _cityImages = [
    'assets/imgs/img3.png',
    'assets/imgs/img2.png',
    'assets/imgs/img1.png',
  ];

  @override
  Widget build(BuildContext context) {
    final isDarkMode = LocalizationHelper.isDarkMode(context);
    final isArabic = LocalizationHelper.isArabic(context);
    final appColors = AppColors();

    return Scaffold(
      backgroundColor:
          isDarkMode ? appColors.getBackgroundColor(isDarkMode) : whiteColor,
      body: SafeArea(
        child: Stack(
          children: [
            // Main content
            Column(
              children: [
                // User Profile Header
                _buildProfileHeader(context, isDarkMode, isArabic, appColors),

                // Service Categories Grid
                _buildServiceCategories(
                    context, isDarkMode, isArabic, appColors),
                const SizedBox(
                  height: 40,
                ),
                // City Image Carousel
                _buildCityImageCarousel(context, isDarkMode, appColors),
              ],
            ),
            // Bottom City Skyline - Fixed at bottom
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: _buildCitySkyline(context, isDarkMode, appColors),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, bool isDarkMode,
      bool isArabic, AppColors appColors) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        textDirection: LocalizationHelper.getTextDirection(context),
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 25,
              backgroundColor: withoutColor,
              child: ClipOval(
                child: Image.asset(
                  'assets/imgs/avatar.png',
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Profile info in the middle
          Expanded(
            child: Column(
              crossAxisAlignment:
                  LocalizationHelper.getCrossAxisAlignment(context),
              children: [
                Text(
                  LocalizationHelper.getString(context, 'welcome'),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: appColors.getTextPrimaryColor(isDarkMode),
                  ),
                  textAlign: isArabic ? TextAlign.right : TextAlign.left,
                ),
                const SizedBox(height: 4),
                Text(
                  isArabic ? 'انتصار المجذوب' : 'Intisar Al-Majzoub',
                  style: TextStyle(
                    fontSize: 14,
                    color: appColors.getTextSecondaryColor(isDarkMode),
                  ),
                  textAlign: isArabic ? TextAlign.right : TextAlign.left,
                ),
              ],
            ),
          ),
          const Spacer(),
          // Logout icon on the left for LTR, right for RTL
          Icon(
            Icons.logout,
            size: 25,
            color: appColors.getIconColor(isDarkMode),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCategories(BuildContext context, bool isDarkMode,
      bool isArabic, AppColors appColors) {
    final categories = <Map<String, dynamic>>[
      {'icon': 'assets/imgs/ser.svg', 'label': 'services'},
      {'icon': 'assets/imgs/lis.svg', 'label': 'building_licenses'},
      {'icon': 'assets/imgs/lan.svg', 'label': 'land_services'},
      {'icon': 'assets/imgs/spa.svg', 'label': 'surveying_services'},
      {'icon': 'assets/imgs/bui.svg', 'label': 'building_materials'},
      {'icon': 'assets/imgs/eng.svg', 'label': 'craftsman'},
      {'icon': 'assets/imgs/eng.svg', 'label': 'engineer'},
      {'icon': 'assets/imgs/pay.svg', 'label': 'payment'},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Column(
        crossAxisAlignment:
            isArabic ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          // Service grid
          SizedBox(
            // height: 200, // Fixed height to prevent overflow
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 25,
                mainAxisSpacing: 20,
                childAspectRatio: 0.7,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return _buildCategoryCard(
                  context,
                  categories[index]['icon'] as String,
                  categories[index]['label'] as String,
                  index,
                  isDarkMode,
                  isArabic,
                  appColors,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(
      BuildContext context,
      String iconPath,
      String labelKey,
      int index,
      bool isDarkMode,
      bool isArabic,
      AppColors appColors) {
    return GestureDetector(
      onTap: () {
        // Navigate to NavbarScreen only when services index (0) is tapped
        if (index == 0) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const NavbarScreen(),
            ),
          );
        }
        // Other services don't navigate
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            iconPath,
            width: 70,
            height: 70,
            color: appColors.getPrimaryColor(isDarkMode),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              LocalizationHelper.getString(context, labelKey),
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: appColors.getTextPrimaryColor(isDarkMode),
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCityImageCarousel(
      BuildContext context, bool isDarkMode, AppColors appColors) {
    return Container(
      margin: const EdgeInsets.all(16),
      height: 220,
      child: Column(
        children: [
          // Main Image Banner
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: blackColor.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(
                  children: [
                    // City Image
                    PageView.builder(
                      onPageChanged: (index) {
                        setState(() {
                          _currentImageIndex = index;
                        });
                      },
                      itemCount: _cityImages.length,
                      itemBuilder: (context, index) {
                        return Image.asset(
                          _cityImages[index],
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: 200,
                        );
                      },
                    ),
                    // Navigation Dots inside image
                    Positioned(
                      bottom: 16,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(_cityImages.length, (index) {
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: index == _currentImageIndex
                                  ? appColors.getPrimaryColor(isDarkMode)
                                  : lightBlackColor.withOpacity(0.4),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCitySkyline(
      BuildContext context, bool isDarkMode, AppColors appColors) {
    return SvgPicture.asset(
      'assets/imgs/foo.svg',
      fit: BoxFit.fitWidth,
      height: 200,
      color: appColors.getPrimaryColor(isDarkMode),
    );
  }
}
