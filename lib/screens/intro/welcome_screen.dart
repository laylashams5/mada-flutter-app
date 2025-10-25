import 'package:flutter/material.dart';
import 'package:mada/screens/services/services_screen.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimationSequence();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  void _initializeAnimations() {
    // Fade animation for the entire content
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    // Slide animation for services list
    _slideController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset(0.0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));
  }

  void _startAnimationSequence() async {
    // Start fade animation
    _fadeController.forward();
    
    // Start slide animation after 300ms
    await Future.delayed(Duration(milliseconds: 300));
    if (mounted) _slideController.forward();
  }

  void _onServiceTap(String serviceName) {
    // Navigate to ServicesScreen if "الخدمات" is selected
    if (serviceName == 'الخدمات') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ServicesScreen(),
        ),
      );
    } else {
      // For other services, show a message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تم اختيار خدمة: $serviceName'),
          backgroundColor: primaryColor,
        ),
      );
    }
  }

  Widget _buildMapSection(ThemeProvider themeProvider) {
    return Expanded(
      child: Stack(
        children: [
          // Map Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/imgs/main-page-map-bg.png',
              fit: BoxFit.cover,
            ),
          ),
          
          // Top Left - Wallet Button
          Positioned(
            top: 16,
            left: 16,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.3),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.account_balance_wallet,
                    color: whiteColor,
                    size: 20,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'المحفظة',
                    style: TextStyle(
                      color: whiteColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Top Right - Menu Button
          Positioned(
            top: 16,
            right: 16,
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: whiteColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('تم فتح القائمة'),
                      backgroundColor: primaryColor,
                    ),
                  );
                },
                icon: Icon(
                  Icons.menu,
                  color: Colors.black87,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServicesList(ThemeProvider themeProvider) {
    final services = [
      {
        'name': 'الخدمات',
        'icon': Icons.location_on,
      },
      {
        'name': 'طعام',
        'icon': Icons.restaurant,
      },
      {
        'name': 'رحلة',
        'icon': Icons.local_taxi,
      },
      {
        'name': 'حرفي',
        'icon': Icons.handyman,
      },
      {
        'name': 'متجر',
        'icon': Icons.store,
      },
    ];

    return SlideTransition(
      position: _slideAnimation,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: Offset(0, -5),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Services List
            ...services.map((service) => _buildServiceItem(
              service['name'] as String,
              service['icon'] as IconData,
            )).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceItem(String name, IconData icon) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _onServiceTap(name),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            child: Row(
              children: [
                Icon(
                  Icons.chevron_left,
                  color: Colors.grey[400],
                  size: 20,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[800],
                    ),
                  ),
                ),
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: primaryColor,
                      width: 1.5,
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: primaryColor,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: whiteColor,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SafeArea(
          child: Column(
            children: [
              // Map Section with Background Image
              _buildMapSection(themeProvider),
              
              // Services List
              _buildServicesList(themeProvider),
            ],
          ),
        ),
      ),
    );
  }
}


