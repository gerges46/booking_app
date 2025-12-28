// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../../core/constants/app_strings.dart';
// import '../../../../core/theme/app_colors.dart';
// import '../../../../core/utils/validators.dart';
// import '../../../../core/widgets/custom_button.dart';
// import '../../../../core/widgets/custom_text_field.dart';
// import '../cubit/auth_cubit.dart';
// import '../cubit/auth_state.dart';

// class RegisterPage extends StatefulWidget {
//   const RegisterPage({super.key});

//   @override
//   State<RegisterPage> createState() => _RegisterPageState();
// }

// class _RegisterPageState extends State<RegisterPage> {
//   final _formKey = GlobalKey<FormState>();
//   final _fullNameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _phoneController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _confirmPasswordController = TextEditingController();
//   bool _obscurePassword = true;
//   bool _obscureConfirmPassword = true;

//   @override
//   void dispose() {
//     _fullNameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _passwordController.dispose();
//     _confirmPasswordController.dispose();
//     super.dispose();
//   }

//   void _register() {
//     if (_formKey.currentState!.validate()) {
//       context.read<AuthCubit>().register(
//             fullName: _fullNameController.text.trim(),
//             email: _emailController.text.trim(),
//             password: _passwordController.text,
//             phoneNumber: _phoneController.text.trim(),
//           );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(AppStrings.register),
//       ),
//       body: SafeArea(
//         child: BlocConsumer<AuthCubit, AuthState>(
//           listener: (context, state) {
//             if (state is AuthError) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(
//                   content: Text(state.message),
//                   backgroundColor: AppColors.error,
//                 ),
//               );
//             } else if (state is AuthAuthenticated) {
//               Navigator.pop(context);
//             }
//           },
//           builder: (context, state) {
//             return SingleChildScrollView(
//               padding: EdgeInsets.all(24.w),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   children: [
//                     SizedBox(height: 20.h),
                    
//                     Text(
//                       'إنشاء حساب جديد',
//                       style: Theme.of(context).textTheme.headlineMedium,
//                       textAlign: TextAlign.center,
//                     ),
                    
//                     SizedBox(height: 8.h),
                    
//                     Text(
//                       'املأ البيانات للبدء',
//                       style: Theme.of(context).textTheme.bodyMedium,
//                       textAlign: TextAlign.center,
//                     ),
                    
//                     SizedBox(height: 32.h),
                    
//                     // Full Name
//                     CustomTextField(
//                       controller: _fullNameController,
//                       label: AppStrings.fullName,
//                       validator: Validators.validateRequired,
//                       prefixIcon: const Icon(Icons.person_outline),
//                     ),
                    
//                     SizedBox(height: 16.h),
                    
//                     // Email
//                     CustomTextField(
//                       controller: _emailController,
//                       label: AppStrings.email,
//                       keyboardType: TextInputType.emailAddress,
//                       validator: Validators.validateEmail,
//                       prefixIcon: const Icon(Icons.email_outlined),
//                     ),
                    
//                     SizedBox(height: 16.h),
                    
//                     // Phone Number
//                     CustomTextField(
//                       controller: _phoneController,
//                       label: AppStrings.phoneNumber,
//                       keyboardType: TextInputType.phone,
//                       validator: Validators.validatePhoneNumber,
//                       prefixIcon: const Icon(Icons.phone_outlined),
//                     ),
                    
//                     SizedBox(height: 16.h),
                    
//                     // Password
//                     CustomTextField(
//                       controller: _passwordController,
//                       label: AppStrings.password,
//                       obscureText: _obscurePassword,
//                       validator: Validators.validatePassword,
//                       prefixIcon: const Icon(Icons.lock_outline),
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                           _obscurePassword
//                               ? Icons.visibility_off_outlined
//                               : Icons.visibility_outlined,
//                         ),
//                         onPressed: () {
//                           setState(() {
//                             _obscurePassword = !_obscurePassword;
//                           });
//                         },
//                       ),
//                     ),
                    
//                     SizedBox(height: 16.h),
                    
//                     // Confirm Password
//                     CustomTextField(
//                       controller: _confirmPasswordController,
//                       label: AppStrings.confirmPassword,
//                       obscureText: _obscureConfirmPassword,
//                       validator: (value) => Validators.validateConfirmPassword(
//                         value,
//                         _passwordController.text,
//                       ),
//                       prefixIcon: const Icon(Icons.lock_outline),
//                       suffixIcon: IconButton(
//                         icon: Icon(
//                           _obscureConfirmPassword
//                               ? Icons.visibility_off_outlined
//                               : Icons.visibility_outlined,
//                         ),
//                         onPressed: () {
//                           setState(() {
//                             _obscureConfirmPassword = !_obscureConfirmPassword;
//                           });
//                         },
//                       ),
//                     ),
                    
//                     SizedBox(height: 32.h),
                    
//                     // Register Button
//                     CustomButton(
//                       text: AppStrings.register,
//                       onPressed: _register,
//                       isLoading: state is AuthLoading,
//                       icon: Icons.person_add_rounded,
//                     ),
                    
//                     SizedBox(height: 16.h),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';

import '../../../../core/widgets/custom_text_field.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _register() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().register(
            fullName: _fullNameController.text.trim(),
            email: _emailController.text.trim(),
            password: _passwordController.text,
            phoneNumber: _phoneController.text.trim(),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    Icon(Icons.error_outline, color: AppColors.white),
                    SizedBox(width: 8.w),
                    Expanded(child: Text(state.message)),
                  ],
                ),
                backgroundColor: AppColors.error,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            );
          } else if (state is AuthAuthenticated) {
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              // Background Decoration
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 150.w,
                  height: 150.w,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha:  0.1),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(100.r),
                    ),
                  ),
                ),
              ),
              
              Positioned(
                bottom: 0,
                left: 0,
                child: Container(
                  width: 200.w,
                  height: 200.w,
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withValues(alpha:  0.1),
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(150.r),
                    ),
                  ),
                ),
              ),

              SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: EdgeInsets.all(24.w),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 20.h),
                          
                          // Back Button
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              width: 40.w,
                              height: 40.w,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(12.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.shadow,
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.arrow_back_ios_new_rounded,
                                size: 18.w,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          
                          SizedBox(height: 32.h),
                          
                          // Header
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'إنشاء حساب جديد',
                                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 28.sp,
                                ),
                              ),
                              
                              SizedBox(height: 8.h),
                              
                              Text(
                                'سجل بياناتك وابدأ رحلتك معنا',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.textSecondary,
                                  fontSize: 16.sp,
                                ),
                              ),
                            ],
                          ),
                          
                          SizedBox(height: 40.h),
                          
                          // Form Fields Container
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(20.r),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.shadow,
                                  blurRadius: 20,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            padding: EdgeInsets.all(24.w),
                            child: Column(
                              children: [
                                // Full Name
                                _buildTextFieldWithLabel(
                                  label: AppStrings.fullName,
                                  child: CustomTextField(
                                    controller: _fullNameController,
                                    label: '',
                                    hint: 'أدخل الاسم الكامل',
                                    validator: Validators.validateRequired,
                                    prefixIcon: Icon(
                                      Icons.person_outline_rounded,
                                      color: AppColors.primary,
                                    ),
                                    borderColor: AppColors.border,
                                    focusedBorderColor: AppColors.primary,
                                    borderRadius: 12.r,
                                    contentPadding: EdgeInsets.all(16.w),
                                    fillColor: AppColors.white,
                                  ),
                                ),
                                
                                SizedBox(height: 20.h),
                                
                                // Email
                                _buildTextFieldWithLabel(
                                  label: AppStrings.email,
                                  child: CustomTextField(
                                    controller: _emailController,
                                    label: '',
                                    hint: 'example@email.com',
                                    keyboardType: TextInputType.emailAddress,
                                    validator: Validators.validateEmail,
                                    prefixIcon: Icon(
                                      Icons.email_outlined,
                                      color: AppColors.primary,
                                    ),
                                    borderColor: AppColors.border,
                                    focusedBorderColor: AppColors.primary,
                                    borderRadius: 12.r,
                                    contentPadding: EdgeInsets.all(16.w),
                                    fillColor: AppColors.white,
                                  ),
                                ),
                                
                                SizedBox(height: 20.h),
                                
                                // Phone Number
                                _buildTextFieldWithLabel(
                                  label: AppStrings.phoneNumber,
                                  child: CustomTextField(
                                    controller: _phoneController,
                                    label: '',
                                    hint: '01XXXXXXXXX',
                                    keyboardType: TextInputType.phone,
                                    validator: Validators.validatePhoneNumber,
                                    prefixIcon: Icon(
                                      Icons.phone_iphone_rounded,
                                      color: AppColors.primary,
                                    ),
                                    borderColor: AppColors.border,
                                    focusedBorderColor: AppColors.primary,
                                    borderRadius: 12.r,
                                    contentPadding: EdgeInsets.all(16.w),
                                    fillColor: AppColors.white,
                                  ),
                                ),
                                
                                SizedBox(height: 20.h),
                                
                                // Password
                                _buildTextFieldWithLabel(
                                  label: AppStrings.password,
                                  child: CustomTextField(
                                    controller: _passwordController,
                                    label: '',
                                    hint: 'أدخل كلمة المرور',
                                    obscureText: _obscurePassword,
                                    validator: Validators.validatePassword,
                                    prefixIcon: Icon(
                                      Icons.lock_outline_rounded,
                                      color: AppColors.primary,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                        color: AppColors.grey,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _obscurePassword = !_obscurePassword;
                                        });
                                      },
                                    ),
                                    borderColor: AppColors.border,
                                    focusedBorderColor: AppColors.primary,
                                    borderRadius: 12.r,
                                    contentPadding: EdgeInsets.all(16.w),
                                    fillColor: AppColors.white,
                                  ),
                                ),
                                
                                SizedBox(height: 20.h),
                                
                                // Confirm Password
                                _buildTextFieldWithLabel(
                                  label: AppStrings.confirmPassword,
                                  child: CustomTextField(
                                    controller: _confirmPasswordController,
                                    label: '',
                                    hint: 'أعد إدخال كلمة المرور',
                                    obscureText: _obscureConfirmPassword,
                                    validator: (value) => Validators.validateConfirmPassword(
                                      value,
                                      _passwordController.text,
                                    ),
                                    prefixIcon: Icon(
                                      Icons.lock_reset_rounded,
                                      color: AppColors.primary,
                                    ),
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscureConfirmPassword
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                        color: AppColors.grey,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _obscureConfirmPassword = !_obscureConfirmPassword;
                                        });
                                      },
                                    ),
                                    borderColor: AppColors.border,
                                    focusedBorderColor: AppColors.primary,
                                    borderRadius: 12.r,
                                    contentPadding: EdgeInsets.all(16.w),
                                    fillColor: AppColors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          
                          SizedBox(height: 32.h),
                          
                          // Register Button with Gradient
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16.r),
                              gradient: const LinearGradient(
                                colors: [
                                  AppColors.primary,
                                  AppColors.primaryLight,
                                ],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withValues(alpha:  0.3),
                                  blurRadius: 15,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: state is AuthLoading ? null : _register,
                                borderRadius: BorderRadius.circular(16.r),
                                child: Container(
                                  height: 56.h,
                                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                                  child: state is AuthLoading
                                      ? Center(
                                          child: SizedBox(
                                            width: 24.w,
                                            height: 24.h,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2.5,
                                              valueColor: const AlwaysStoppedAnimation<Color>(
                                                AppColors.white,
                                              ),
                                            ),
                                          ),
                                        )
                                      : Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.person_add_alt_1_rounded,
                                              size: 20.sp,
                                              color: AppColors.white,
                                            ),
                                            SizedBox(width: 8.w),
                                            Text(
                                              AppStrings.register,
                                              style: TextStyle(
                                                color: AppColors.white,
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                ),
                              ),
                            ),
                          ),
                          
                          SizedBox(height: 24.h),
                          
                          // Terms & Conditions
                          Center(
                            child: RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.textSecondary,
                                  fontSize: 12.sp,
                                ),
                                children: [
                                  const TextSpan(text: 'بالضغط على "إنشاء حساب" فأنت توافق على '),
                                  TextSpan(
                                    text: 'الشروط والأحكام',
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                  const TextSpan(text: ' و '),
                                  TextSpan(
                                    text: 'سياسة الخصوصية',
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          
                          SizedBox(height: 40.h),
                          
                          // Already have account
                          Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'لديك حساب بالفعل؟',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                GestureDetector(
                                  onTap: () => Navigator.pop(context),
                                  child: Text(
                                    'سجل الدخول',
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14.sp,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          
                          SizedBox(height: 20.h),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTextFieldWithLabel({
    required String label,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 14.sp,
          ),
        ),
        SizedBox(height: 8.h),
        child,
      ],
    );
  }
}