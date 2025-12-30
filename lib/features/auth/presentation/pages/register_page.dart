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

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../../core/constants/app_strings.dart';
// import '../../../../core/theme/app_colors.dart';
// import '../../../../core/utils/validators.dart';

// import '../../../../core/widgets/custom_text_field.dart';
// import '../cubit/auth_cubit.dart';
// import '../cubit/auth_state.dart';
// import '../../../user/home/presentation/pages/home_page.dart';
// import '../../../admin/presentation/pages/admin_dashboard_page.dart';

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
//         fullName: _fullNameController.text.trim(),
//         email: _emailController.text.trim(),
//         password: _passwordController.text,
//         phoneNumber: _phoneController.text.trim(),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     return Scaffold(
//       backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
//       body: BlocConsumer<AuthCubit, AuthState>(
//         listener: (context, state) {
//           if (state is AuthError) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Row(
//                   children: [
//                     Icon(Icons.error_outline, color: AppColors.white),
//                     SizedBox(width: 8.w),
//                     Expanded(child: Text(state.message)),
//                   ],
//                 ),
//                 backgroundColor: AppColors.error,
//                 behavior: SnackBarBehavior.floating,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12.r),
//                 ),
//               ),
//             );
//           } else if (state is AuthAuthenticated) {
//             // Auto-login after registration - navigate to home
//             final role = state.user.role.trim().toLowerCase();
//             Widget destination;
//             if (role == 'admin') {
//               destination = const AdminDashboardPage();
//             } else {
//               destination = const HomePage();
//             }
//             Navigator.pushAndRemoveUntil(
//               context,
//               PageRouteBuilder(
//                 pageBuilder: (context, animation, secondaryAnimation) =>
//                     destination,
//                 transitionsBuilder:
//                     (context, animation, secondaryAnimation, child) {
//                       return FadeTransition(
//                         opacity: animation,
//                         child: SlideTransition(
//                           position:
//                               Tween<Offset>(
//                                 begin: const Offset(0.0, 0.1),
//                                 end: Offset.zero,
//                               ).animate(
//                                 CurvedAnimation(
//                                   parent: animation,
//                                   curve: Curves.easeOutCubic,
//                                 ),
//                               ),
//                           child: child,
//                         ),
//                       );
//                     },
//                 transitionDuration: const Duration(milliseconds: 300),
//               ),
//               (route) => false,
//             );
//           }
//         },
//         builder: (context, state) {
//           return Stack(
//             children: [
//               // Background Decoration
//               Positioned(
//                 top: 0,
//                 right: 0,
//                 child: Container(
//                   width: 150.w,
//                   height: 150.w,
//                   decoration: BoxDecoration(
//                     color: isDark
//                         ? AppColors.primaryDark.withValues(alpha: 0.15)
//                         : AppColors.primary.withValues(alpha: 0.1),
//                     borderRadius: BorderRadius.only(
//                       bottomLeft: Radius.circular(100.r),
//                     ),
//                   ),
//                 ),
//               ),

//               Positioned(
//                 bottom: 0,
//                 left: 0,
//                 child: Container(
//                   width: 200.w,
//                   height: 200.w,
//                   decoration: BoxDecoration(
//                     color: isDark
//                         ? AppColors.secondaryDark.withValues(alpha: 0.15)
//                         : AppColors.secondary.withValues(alpha: 0.1),
//                     borderRadius: BorderRadius.only(
//                       topRight: Radius.circular(150.r),
//                     ),
//                   ),
//                 ),
//               ),

//               SafeArea(
//                 child: SingleChildScrollView(
//                   physics: const BouncingScrollPhysics(),
//                   child: Padding(
//                     padding: EdgeInsets.all(24.w),
//                     child: Form(
//                       key: _formKey,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           SizedBox(height: 20.h),

//                           // Back Button
//                           GestureDetector(
//                             onTap: () => Navigator.pop(context),
//                             child: Container(
//                               width: 40.w,
//                               height: 40.w,
//                               decoration: BoxDecoration(
//                                 color: AppColors.white,
//                                 borderRadius: BorderRadius.circular(12.r),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: AppColors.shadow,
//                                     blurRadius: 8,
//                                     offset: const Offset(0, 2),
//                                   ),
//                                 ],
//                               ),
//                               child: Icon(
//                                 Icons.arrow_back_ios_new_rounded,
//                                 size: 18.w,
//                                 color: AppColors.textPrimary,
//                               ),
//                             ),
//                           ),

//                           SizedBox(height: 32.h),

//                           // Header
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'إنشاء حساب جديد',
//                                 style: Theme.of(context).textTheme.headlineLarge
//                                     ?.copyWith(
//                                       color: AppColors.primary,
//                                       fontWeight: FontWeight.bold,
//                                       fontSize: 28.sp,
//                                     ),
//                               ),

//                               SizedBox(height: 8.h),

//                               Text(
//                                 'سجل بياناتك وابدأ رحلتك معنا',
//                                 style: Theme.of(context).textTheme.bodyMedium
//                                     ?.copyWith(
//                                       color: AppColors.textSecondary,
//                                       fontSize: 16.sp,
//                                     ),
//                               ),
//                             ],
//                           ),

//                           SizedBox(height: 40.h),

//                           // Form Fields Container
//                           Container(
//                             decoration: BoxDecoration(
//                               color: isDark
//                                   ? AppColors.cardDark
//                                   : AppColors.white,
//                               borderRadius: BorderRadius.circular(20.r),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: isDark
//                                       ? Colors.black.withValues(alpha: 0.3)
//                                       : AppColors.shadow,
//                                   blurRadius: 20,
//                                   offset: const Offset(0, 4),
//                                 ),
//                               ],
//                             ),
//                             padding: EdgeInsets.all(24.w),
//                             child: Column(
//                               children: [
//                                 // Full Name
//                                 _buildTextFieldWithLabel(
//                                   label: AppStrings.fullName,
//                                   child: CustomTextField(
//                                     controller: _fullNameController,
//                                     label: '',
//                                     hint: 'أدخل الاسم الكامل',
//                                     validator: Validators.validateRequired,
//                                     prefixIcon: Icon(
//                                       Icons.person_outline_rounded,
//                                       color: AppColors.primary,
//                                     ),
//                                     borderColor: isDark
//                                         ? AppColors.borderDark
//                                         : AppColors.border,
//                                     focusedBorderColor: AppColors.primary,
//                                     borderRadius: 12.r,
//                                     contentPadding: EdgeInsets.all(16.w),
//                                     fillColor: isDark
//                                         ? AppColors.cardDark
//                                         : AppColors.white,
//                                   ),
//                                 ),

//                                 SizedBox(height: 20.h),

//                                 // Email
//                                 _buildTextFieldWithLabel(
//                                   label: AppStrings.email,
//                                   child: CustomTextField(
//                                     controller: _emailController,
//                                     label: '',
//                                     hint: 'example@email.com',
//                                     keyboardType: TextInputType.emailAddress,
//                                     validator: Validators.validateEmail,
//                                     prefixIcon: Icon(
//                                       Icons.email_outlined,
//                                       color: AppColors.primary,
//                                     ),
//                                     borderColor: isDark
//                                         ? AppColors.borderDark
//                                         : AppColors.border,
//                                     focusedBorderColor: AppColors.primary,
//                                     borderRadius: 12.r,
//                                     contentPadding: EdgeInsets.all(16.w),
//                                     fillColor: isDark
//                                         ? AppColors.cardDark
//                                         : AppColors.white,
//                                   ),
//                                 ),

//                                 SizedBox(height: 20.h),

//                                 // Phone Number
//                                 _buildTextFieldWithLabel(
//                                   label: AppStrings.phoneNumber,
//                                   child: CustomTextField(
//                                     controller: _phoneController,
//                                     label: '',
//                                     hint: '01XXXXXXXXX',
//                                     keyboardType: TextInputType.phone,
//                                     validator: Validators.validatePhoneNumber,
//                                     prefixIcon: Icon(
//                                       Icons.phone_iphone_rounded,
//                                       color: AppColors.primary,
//                                     ),
//                                     borderColor: isDark
//                                         ? AppColors.borderDark
//                                         : AppColors.border,
//                                     focusedBorderColor: AppColors.primary,
//                                     borderRadius: 12.r,
//                                     contentPadding: EdgeInsets.all(16.w),
//                                     fillColor: isDark
//                                         ? AppColors.cardDark
//                                         : AppColors.white,
//                                   ),
//                                 ),

//                                 SizedBox(height: 20.h),

//                                 // Password
//                                 _buildTextFieldWithLabel(
//                                   label: AppStrings.password,
//                                   child: CustomTextField(
//                                     controller: _passwordController,
//                                     label: '',
//                                     hint: 'أدخل كلمة المرور',
//                                     obscureText: _obscurePassword,
//                                     validator: Validators.validatePassword,
//                                     prefixIcon: Icon(
//                                       Icons.lock_outline_rounded,
//                                       color: AppColors.primary,
//                                     ),
//                                     suffixIcon: IconButton(
//                                       icon: Icon(
//                                         _obscurePassword
//                                             ? Icons.visibility_off_outlined
//                                             : Icons.visibility_outlined,
//                                         color: AppColors.grey,
//                                       ),
//                                       onPressed: () {
//                                         setState(() {
//                                           _obscurePassword = !_obscurePassword;
//                                         });
//                                       },
//                                     ),
//                                     borderColor: isDark
//                                         ? AppColors.borderDark
//                                         : AppColors.border,
//                                     focusedBorderColor: AppColors.primary,
//                                     borderRadius: 12.r,
//                                     contentPadding: EdgeInsets.all(16.w),
//                                     fillColor: isDark
//                                         ? AppColors.cardDark
//                                         : AppColors.white,
//                                   ),
//                                 ),

//                                 SizedBox(height: 20.h),

//                                 // Confirm Password
//                                 _buildTextFieldWithLabel(
//                                   label: AppStrings.confirmPassword,
//                                   child: CustomTextField(
//                                     controller: _confirmPasswordController,
//                                     label: '',
//                                     hint: 'أعد إدخال كلمة المرور',
//                                     obscureText: _obscureConfirmPassword,
//                                     validator: (value) =>
//                                         Validators.validateConfirmPassword(
//                                           value,
//                                           _passwordController.text,
//                                         ),
//                                     prefixIcon: Icon(
//                                       Icons.lock_reset_rounded,
//                                       color: AppColors.primary,
//                                     ),
//                                     suffixIcon: IconButton(
//                                       icon: Icon(
//                                         _obscureConfirmPassword
//                                             ? Icons.visibility_off_outlined
//                                             : Icons.visibility_outlined,
//                                         color: AppColors.grey,
//                                       ),
//                                       onPressed: () {
//                                         setState(() {
//                                           _obscureConfirmPassword =
//                                               !_obscureConfirmPassword;
//                                         });
//                                       },
//                                     ),
//                                     borderColor: isDark
//                                         ? AppColors.borderDark
//                                         : AppColors.border,
//                                     focusedBorderColor: AppColors.primary,
//                                     borderRadius: 12.r,
//                                     contentPadding: EdgeInsets.all(16.w),
//                                     fillColor: isDark
//                                         ? AppColors.cardDark
//                                         : AppColors.white,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),

//                           SizedBox(height: 32.h),

//                           // Register Button with Gradient
//                           Container(
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(16.r),
//                               gradient: const LinearGradient(
//                                 colors: [
//                                   AppColors.primary,
//                                   AppColors.primaryLight,
//                                 ],
//                                 begin: Alignment.centerLeft,
//                                 end: Alignment.centerRight,
//                               ),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: AppColors.primary.withValues(
//                                     alpha: 0.3,
//                                   ),
//                                   blurRadius: 15,
//                                   offset: const Offset(0, 4),
//                                 ),
//                               ],
//                             ),
//                             child: Material(
//                               color: Colors.transparent,
//                               child: InkWell(
//                                 onTap: state is AuthLoading ? null : _register,
//                                 borderRadius: BorderRadius.circular(16.r),
//                                 child: Container(
//                                   height: 56.h,
//                                   padding: EdgeInsets.symmetric(
//                                     horizontal: 24.w,
//                                   ),
//                                   child: state is AuthLoading
//                                       ? Center(
//                                           child: SizedBox(
//                                             width: 24.w,
//                                             height: 24.h,
//                                             child: CircularProgressIndicator(
//                                               strokeWidth: 2.5,
//                                               valueColor:
//                                                   const AlwaysStoppedAnimation<
//                                                     Color
//                                                   >(AppColors.white),
//                                             ),
//                                           ),
//                                         )
//                                       : Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.center,
//                                           children: [
//                                             Icon(
//                                               Icons.person_add_alt_1_rounded,
//                                               size: 20.sp,
//                                               color: AppColors.white,
//                                             ),
//                                             SizedBox(width: 8.w),
//                                             Text(
//                                               AppStrings.register,
//                                               style: TextStyle(
//                                                 color: AppColors.white,
//                                                 fontSize: 16.sp,
//                                                 fontWeight: FontWeight.w600,
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                 ),
//                               ),
//                             ),
//                           ),

//                           SizedBox(height: 24.h),

//                           // Terms & Conditions
//                           Center(
//                             child: RichText(
//                               textAlign: TextAlign.center,
//                               text: TextSpan(
//                                 style: Theme.of(context).textTheme.bodySmall
//                                     ?.copyWith(
//                                       color: AppColors.textSecondary,
//                                       fontSize: 12.sp,
//                                     ),
//                                 children: [
//                                   const TextSpan(
//                                     text:
//                                         'بالضغط على "إنشاء حساب" فأنت توافق على ',
//                                   ),
//                                   TextSpan(
//                                     text: 'الشروط والأحكام',
//                                     style: TextStyle(
//                                       color: AppColors.primary,
//                                       fontWeight: FontWeight.bold,
//                                       decoration: TextDecoration.underline,
//                                     ),
//                                   ),
//                                   const TextSpan(text: ' و '),
//                                   TextSpan(
//                                     text: 'سياسة الخصوصية',
//                                     style: TextStyle(
//                                       color: AppColors.primary,
//                                       fontWeight: FontWeight.bold,
//                                       decoration: TextDecoration.underline,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),

//                           SizedBox(height: 40.h),

//                           // Already have account
//                           Center(
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Text(
//                                   'لديك حساب بالفعل؟',
//                                   style: Theme.of(context).textTheme.bodyMedium
//                                       ?.copyWith(
//                                         color: AppColors.textSecondary,
//                                       ),
//                                 ),
//                                 SizedBox(width: 8.w),
//                                 GestureDetector(
//                                   onTap: () => Navigator.pop(context),
//                                   child: Text(
//                                     'سجل الدخول',
//                                     style: TextStyle(
//                                       color: AppColors.primary,
//                                       fontWeight: FontWeight.bold,
//                                       fontSize: 14.sp,
//                                       decoration: TextDecoration.underline,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),

//                           SizedBox(height: 20.h),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildTextFieldWithLabel({
//     required String label,
//     required Widget child,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontWeight: FontWeight.w600,
//             fontSize: 14.sp,
//           ),
//         ),
//         SizedBox(height: 8.h),
//         child,
//       ],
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
import '../../../user/home/presentation/pages/home_page.dart';
import '../../../admin/presentation/pages/admin_dashboard_page.dart';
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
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
            final role = state.user.role.trim().toLowerCase();
            Widget destination;
            if (role == 'admin') {
              destination = const AdminDashboardPage();
            } else {
              destination = const HomePage();
            }
            Navigator.pushAndRemoveUntil(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    destination,
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position:
                              Tween<Offset>(
                                begin: const Offset(0.0, 0.1),
                                end: Offset.zero,
                              ).animate(
                                CurvedAnimation(
                                  parent: animation,
                                  curve: Curves.easeOutCubic,
                                ),
                              ),
                          child: child,
                        ),
                      );
                    },
                transitionDuration: const Duration(milliseconds: 300),
              ),
              (route) => false,
            );
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              // Enhanced Background with Gradient
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                      colors: isDark
                          ? [
                              AppColors.backgroundDark,
                              AppColors.backgroundDark.withValues(alpha: 0.95),
                              AppColors.backgroundDark,
                            ]
                          : [
                              AppColors.background,
                              Colors.white,
                              AppColors.background.withValues(alpha: 0.9),
                            ],
                    ),
                  ),
                ),
              ),

              // Decorative elements
              Positioned(
                top: -50.w,
                right: -50.w,
                child: Container(
                  width: 200.w,
                  height: 200.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary.withValues(alpha:  0.08),
                        AppColors.primaryLight.withValues(alpha:  0.04),
                      ],
                    ),
                  ),
                ),
              ),
              
              Positioned(
                bottom: -100.w,
                left: -100.w,
                child: Container(
                  width: 300.w,
                  height: 300.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        AppColors.secondary.withValues(alpha: 0.06),
                        AppColors.secondaryLight.withValues(alpha: 0.02),
                      ],
                    ),
                  ),
                ),
              ),

              SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                    child: Column(
                      children: [
                        SizedBox(height: 10.h),

                        // Header Section with Logo
                        Column(
                          children: [
                            // Animated logo/icon
                            Container(
                              width: 60.w,
                              height: 60.w,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.primary,
                                    AppColors.primaryLight,
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primary.withValues(alpha: 0.3),
                                    blurRadius: 15,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.person_add_alt_1_rounded,
                                color: Colors.white,
                                size: 30.w,
                              ),
                            ),
                            
                            SizedBox(height: 16.h),
                            
                            Text(
                              'إنشاء حساب جديد',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 28.sp,
                                fontWeight: FontWeight.bold,
                                letterSpacing: -0.5,
                              ),
                            ),
                            
                            SizedBox(height: 8.h),
                            
                            Text(
                              'انضم إلينا وابدأ رحلتك',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 40.h),

                        // Form Card
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.cardDark.withValues(alpha: 0.95)
                                : Colors.white.withValues(alpha: 0.95),
                            borderRadius: BorderRadius.circular(24.r),
                            boxShadow: [
                              BoxShadow(
                                color: isDark
                                    ? Colors.black.withValues(alpha: 0.2)
                                    : Colors.black.withValues(alpha:  0.05),
                                blurRadius: 40,
                                spreadRadius: -5,
                                offset: const Offset(0, 20),
                              ),
                            ],
                            border: Border.all(
                              color: isDark
                                  ? AppColors.borderDark.withValues(alpha: 0.1)
                                  : Colors.white.withValues(alpha:  0.5),
                              width: 1,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(24.w),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                children: [
                                  // Full Name
                                  _buildTextField(
                                    controller: _fullNameController,
                                    label: AppStrings.fullName,
                                    hint: 'أدخل الاسم الكامل',
                                    prefixIcon: Icons.person_outline_rounded,
                                    validator: Validators.validateRequired,
                                    isDark: isDark,
                                  ),

                                  SizedBox(height: 20.h),

                                  // Email
                                  _buildTextField(
                                    controller: _emailController,
                                    label: AppStrings.email,
                                    hint: 'example@email.com',
                                    prefixIcon: Icons.email_outlined,
                                    keyboardType: TextInputType.emailAddress,
                                    validator: Validators.validateEmail,
                                    isDark: isDark,
                                  ),

                                  SizedBox(height: 20.h),

                                  // Phone Number
                                  _buildTextField(
                                    controller: _phoneController,
                                    label: AppStrings.phoneNumber,
                                    hint: '01XXXXXXXXX',
                                    prefixIcon: Icons.phone_iphone_rounded,
                                    keyboardType: TextInputType.phone,
                                    validator: Validators.validatePhoneNumber,
                                    isDark: isDark,
                                  ),

                                  SizedBox(height: 20.h),

                                  // Password
                                  _buildPasswordField(
                                    controller: _passwordController,
                                    label: AppStrings.password,
                                    hint: 'أدخل كلمة المرور',
                                    obscureText: _obscurePassword,
                                    validator: Validators.validatePassword,
                                    onToggleVisibility: () {
                                      setState(() {
                                        _obscurePassword = !_obscurePassword;
                                      });
                                    },
                                    isDark: isDark,
                                  ),

                                  SizedBox(height: 20.h),

                                  // Confirm Password
                                  _buildPasswordField(
                                    controller: _confirmPasswordController,
                                    label: AppStrings.confirmPassword,
                                    hint: 'أعد إدخال كلمة المرور',
                                    obscureText: _obscureConfirmPassword,
                                    validator: (value) =>
                                        Validators.validateConfirmPassword(
                                          value,
                                          _passwordController.text,
                                        ),
                                    onToggleVisibility: () {
                                      setState(() {
                                        _obscureConfirmPassword =
                                            !_obscureConfirmPassword;
                                      });
                                    },
                                    isConfirm: true,
                                    isDark: isDark,
                                  ),

                                  SizedBox(height: 32.h),

                                  // Register Button
                                  Container(
                                    width: double.infinity,
                                    height: 56.h,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16.r),
                                      gradient: LinearGradient(
                                        colors: [
                                          AppColors.primary,
                                          AppColors.primaryLight,
                                        ],
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.primary.withValues(alpha: 0.4),
                                          blurRadius: 15,
                                          offset: const Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    child: Material(
                                      color: Colors.transparent,
                                      borderRadius: BorderRadius.circular(16.r),
                                      child: InkWell(
                                        onTap: state is AuthLoading ? null : _register,
                                        borderRadius: BorderRadius.circular(16.r),
                                        child: Center(
                                          child: state is AuthLoading
                                              ? SizedBox(
                                                  width: 24.w,
                                                  height: 24.h,
                                                  child: CircularProgressIndicator(
                                                    strokeWidth: 2.5,
                                                    valueColor:
                                                        const AlwaysStoppedAnimation<
                                                            Color>(AppColors.white),
                                                  ),
                                                )
                                              : Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Icon(
                                                      Icons.person_add_rounded,
                                                      size: 20.w,
                                                      color: AppColors.white,
                                                    ),
                                                    SizedBox(width: 12.w),
                                                    Text(
                                                      AppStrings.register,
                                                      style: TextStyle(
                                                        color: AppColors.white,
                                                        fontSize: 16.sp,
                                                        fontWeight: FontWeight.w600,
                                                        letterSpacing: 0.5,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 24.h),

                        // Login Link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'لديك حساب بالفعل؟',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12.w,
                                  vertical: 6.h,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8.r),
                                  color: AppColors.primary.withValues(alpha: 0.1),
                                ),
                                child: Text(
                                  'سجل الدخول',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 40.h),
                      ],
                    ),
                  ),
                ),
              ),

              // Back Button
              Positioned(
                top: 16.h,
                left: 16.w,
                child: Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.cardDark.withValues(alpha: 0.8)
                        : Colors.white.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(12.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 18.w,
                      color: AppColors.primary,
                    ),
                    splashRadius: 20.w,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData prefixIcon,
    required String? Function(String?)? validator,
    required bool isDark,
    TextInputType keyboardType = TextInputType.text,
  }) {
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: CustomTextField(
            controller: controller,
            label: '',
            hint: hint,
            keyboardType: keyboardType,
            validator: validator,
            prefixIcon: Icon(
              prefixIcon,
              color: AppColors.primary.withValues(alpha: 0.7),
              size: 20.w,
            ),
            borderColor: Colors.transparent,
            focusedBorderColor: AppColors.primary,
            borderRadius: 12.r,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 14.h,
            ),
            fillColor: isDark
                ? AppColors.cardDark.withValues(alpha: 0.8)
                : Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required bool obscureText,
    required String? Function(String?)? validator,
    required VoidCallback onToggleVisibility,
    required bool isDark,
    bool isConfirm = false,
  }) {
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: CustomTextField(
            controller: controller,
            label: '',
            hint: hint,
            obscureText: obscureText,
            validator: validator,
            prefixIcon: Icon(
              isConfirm ? Icons.lock_reset_rounded : Icons.lock_outline_rounded,
              color: AppColors.primary.withValues(alpha: 0.7),
              size: 20.w,
            ),
            suffixIcon: IconButton(
              onPressed: onToggleVisibility,
              icon: Icon(
                obscureText
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppColors.textSecondary.withValues(alpha:  0.5),
                size: 20.w,
              ),
            ),
            borderColor: Colors.transparent,
            focusedBorderColor: AppColors.primary,
            borderRadius: 12.r,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 14.h,
            ),
            fillColor: isDark
                ? AppColors.cardDark.withValues(alpha: 0.8)
                : Colors.white,
          ),
        ),
      ],
    );
  }
}