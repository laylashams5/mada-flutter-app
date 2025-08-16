import 'package:flutter/material.dart';

import '../../config/app_config.dart';
import '../../theme/app_theme.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;
  bool _isEmailSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handleResetPassword() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _isLoading = false;
        _isEmailSent = true;
      });
    }
  }

  void _handleResendEmail() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('تم إرسال رابط إعادة تعيين كلمة المرور مرة أخرى'),
          backgroundColor:successColor,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:backgroundColor,
      appBar: AppBar(
        title: const Text('نسيت كلمة المرور'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConfig.defaultPadding),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
                
                // Header
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color:warningColor,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: const Icon(
                          Icons.lock_reset,
                          size: 50,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'نسيت كلمة المرور؟',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color:textPrimaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'لا تقلق! يمكننا مساعدتك في إعادة تعيين كلمة المرور الخاصة بك. أدخل بريدك الإلكتروني وسنرسل لك رابط إعادة التعيين.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color:textSecondaryColor,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 40),
                
                if (!_isEmailSent) ...[
                  // Reset Password Form
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConfig.largePadding),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'إعادة تعيين كلمة المرور',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color:primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 32),
                          
                          // Email Field
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            textDirection: TextDirection.ltr,
                            decoration: const InputDecoration(
                              labelText: 'البريد الإلكتروني',
                              hintText: 'أدخل بريدك الإلكتروني',
                              prefixIcon: Icon(Icons.email_outlined),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'يرجى إدخال البريد الإلكتروني';
                              }
                              if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                                return 'يرجى إدخال بريد إلكتروني صحيح';
                              }
                              return null;
                            },
                          ),
                          
                          const SizedBox(height: 32),
                          
                          // Reset Button
                          ElevatedButton(
                            onPressed: _isLoading ? null : _handleResetPassword,
                            child: _isLoading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                    ),
                                  )
                                : const Text('إرسال رابط إعادة التعيين'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ] else ...[
                  // Success Message
                  Card(
                    color:successColor.withOpacity(0.1),
                    child: Padding(
                      padding: const EdgeInsets.all(AppConfig.largePadding),
                      child: Column(
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            size: 64,
                            color:successColor,
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'تم إرسال الرابط!',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color:successColor,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'تم إرسال رابط إعادة تعيين كلمة المرور إلى بريدك الإلكتروني. يرجى التحقق من صندوق الوارد الخاص بك.',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color:textSecondaryColor,
                              height: 1.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 32),
                          
                          // Resend Button
                          OutlinedButton(
                            onPressed: _isLoading ? null : _handleResendEmail,
                            child: _isLoading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
                                    ),
                                  )
                                : const Text('إعادة إرسال الرابط'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                
                const SizedBox(height: 32),
                
                // Additional Help
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppConfig.largePadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'نصائح مفيدة:',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color:primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildHelpItem(
                          Icons.check_circle_outline,
                          'تأكد من إدخال البريد الإلكتروني الصحيح',
                        ),
                        const SizedBox(height: 12),
                        _buildHelpItem(
                          Icons.check_circle_outline,
                          'تحقق من مجلد الرسائل غير المرغوب فيها',
                        ),
                        const SizedBox(height: 12),
                        _buildHelpItem(
                          Icons.check_circle_outline,
                          'انتظر بضع دقائق قبل إعادة المحاولة',
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Back to Login
                Center(
                  child: TextButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('العودة إلى تسجيل الدخول'),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Contact Support
                Center(
                  child: Text(
                    'هل تحتاج إلى مساعدة؟ ',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color:textSecondaryColor,
                    ),
                  ),
                ),
                Center(
                  child: TextButton(
                    onPressed: () {
                      // Navigate to support
                    },
                    child: Text(
                      'تواصل مع الدعم الفني',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color:primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHelpItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color:successColor,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color:textSecondaryColor,
            ),
          ),
        ),
      ],
    );
  }
} 