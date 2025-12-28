// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
// import '../../../../core/constants/app_strings.dart';
// import '../../../../core/theme/app_colors.dart';
// import '../../../../core/widgets/custom_button.dart';
// import '../cubit/booking_cubit.dart';
// import '../cubit/booking_state.dart';

// class CreateBookingPage extends StatefulWidget {
//   const CreateBookingPage({super.key});

//   @override
//   State<CreateBookingPage> createState() => _CreateBookingPageState();
// }

// class _CreateBookingPageState extends State<CreateBookingPage> {
//   final _formKey = GlobalKey<FormState>();
//   DateTime? _selectedDate;
//   TimeOfDay? _selectedTime;
//   int _selectedServiceId = 1;

//   final List<Map<String, dynamic>> _services = [
//     {'id': 1, 'name': 'حجز قاعة', 'icon': Icons.meeting_room_rounded},
//     {'id': 2, 'name': 'حجز استشارة', 'icon': Icons.psychology_rounded},
//     {'id': 3, 'name': 'حجز خدمة', 'icon': Icons.room_service_rounded},
//   ];

//   Future<void> _selectDate() async {
//     final date = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime.now().add(const Duration(days: 365)),
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: const ColorScheme.light(
//               primary: AppColors.primary,
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );

//     if (date != null) {
//       setState(() {
//         _selectedDate = date;
//       });
//     }
//   }

//   Future<void> _selectTime() async {
//     final time = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: const ColorScheme.light(
//               primary: AppColors.primary,
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );

//     if (time != null) {
//       setState(() {
//         _selectedTime = time;
//       });
//     }
//   }

//   void _createBooking() {
//     if (_formKey.currentState!.validate()) {
//       if (_selectedDate == null || _selectedTime == null) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('الرجاء اختيار التاريخ والوقت'),
//             backgroundColor: AppColors.error,
//           ),
//         );
//         return;
//       }

//       final bookingDateTime = DateTime(
//         _selectedDate!.year,
//         _selectedDate!.month,
//         _selectedDate!.day,
//         _selectedTime!.hour,
//         _selectedTime!.minute,
//       );

//       context.read<BookingCubit>().createBooking(
//             serviceId: _selectedServiceId,
//             bookingDate: bookingDateTime,
//           );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(AppStrings.createBooking),
//       ),
//       body: BlocConsumer<BookingCubit, BookingState>(
//         listener: (context, state) {
//           if (state is BookingError) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text(state.message),
//                 backgroundColor: AppColors.error,
//               ),
//             );
//           } else if (state is BookingCreateSuccess) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(
//                 content: Text(AppStrings.bookingCreatedSuccess),
//                 backgroundColor: AppColors.success,
//               ),
//             );
//             Navigator.pop(context, true);
//           }
//         },
//         builder: (context, state) {
//           return SingleChildScrollView(
//             padding: EdgeInsets.all(24.w),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     AppStrings.serviceType,
//                     style: Theme.of(context).textTheme.titleLarge,
//                   ),
                  
//                   SizedBox(height: 16.h),
                  
//                   // Service Selection
//                   ...List.generate(_services.length, (index) {
//                     final service = _services[index];
//                     return Padding(
//                       padding: EdgeInsets.only(bottom: 12.h),
//                       child: InkWell(
//                         onTap: () {
//                           setState(() {
//                             _selectedServiceId = service['id'];
//                           });
//                         },
//                         borderRadius: BorderRadius.circular(12.r),
//                         child: Container(
//                           padding: EdgeInsets.all(16.w),
//                           decoration: BoxDecoration(
//                             border: Border.all(
//                               color: _selectedServiceId == service['id']
//                                   ? AppColors.primary
//                                   : AppColors.border,
//                               width: _selectedServiceId == service['id'] ? 2 : 1,
//                             ),
//                             borderRadius: BorderRadius.circular(12.r),
//                             color: _selectedServiceId == service['id']
//                                 ? AppColors.primary.withOpacity(0.05)
//                                 : null,
//                           ),
//                           child: Row(
//                             children: [
//                               Container(
//                                 width: 48.w,
//                                 height: 48.h,
//                                 decoration: BoxDecoration(
//                                   color: _selectedServiceId == service['id']
//                                       ? AppColors.primary
//                                       : AppColors.greyLight,
//                                   borderRadius: BorderRadius.circular(12.r),
//                                 ),
//                                 child: Icon(
//                                   service['icon'],
//                                   color: _selectedServiceId == service['id']
//                                       ? AppColors.white
//                                       : AppColors.greyDark,
//                                   size: 24.sp,
//                                 ),
//                               ),
//                               SizedBox(width: 16.w),
//                               Text(
//                                 service['name'],
//                                 style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                                       color: _selectedServiceId == service['id']
//                                           ? AppColors.primary
//                                           : AppColors.textPrimary,
//                                     ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   }),
                  
//                   SizedBox(height: 24.h),
                  
//                   Text(
//                     AppStrings.bookingDate,
//                     style: Theme.of(context).textTheme.titleLarge,
//                   ),
                  
//                   SizedBox(height: 16.h),
                  
//                   // Date Selection
//                   InkWell(
//                     onTap: _selectDate,
//                     borderRadius: BorderRadius.circular(12.r),
//                     child: Container(
//                       padding: EdgeInsets.all(16.w),
//                       decoration: BoxDecoration(
//                         border: Border.all(color: AppColors.border),
//                         borderRadius: BorderRadius.circular(12.r),
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.calendar_today_rounded,
//                             color: AppColors.primary,
//                             size: 24.sp,
//                           ),
//                           SizedBox(width: 16.w),
//                           Expanded(
//                             child: Text(
//                               _selectedDate == null
//                                   ? 'اختر التاريخ'
//                                   : DateFormat('yyyy-MM-dd', 'ar').format(_selectedDate!),
//                               style: Theme.of(context).textTheme.bodyLarge,
//                             ),
//                           ),
//                           Icon(
//                             Icons.arrow_forward_ios_rounded,
//                             size: 16.sp,
//                             color: AppColors.textSecondary,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
                  
//                   SizedBox(height: 16.h),
                  
//                   // Time Selection
//                   InkWell(
//                     onTap: _selectTime,
//                     borderRadius: BorderRadius.circular(12.r),
//                     child: Container(
//                       padding: EdgeInsets.all(16.w),
//                       decoration: BoxDecoration(
//                         border: Border.all(color: AppColors.border),
//                         borderRadius: BorderRadius.circular(12.r),
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.access_time_rounded,
//                             color: AppColors.primary,
//                             size: 24.sp,
//                           ),
//                           SizedBox(width: 16.w),
//                           Expanded(
//                             child: Text(
//                               _selectedTime == null
//                                   ? 'اختر الوقت'
//                                   : _selectedTime!.format(context),
//                               style: Theme.of(context).textTheme.bodyLarge,
//                             ),
//                           ),
//                           Icon(
//                             Icons.arrow_forward_ios_rounded,
//                             size: 16.sp,
//                             color: AppColors.textSecondary,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
                  
//                   SizedBox(height: 40.h),
                  
//                   CustomButton(
//                     text: AppStrings.submit,
//                     onPressed: _createBooking,
//                     isLoading: state is BookingLoading,
//                     icon: Icons.check_circle_rounded,
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
// import '../../../../core/constants/app_strings.dart';
// import '../../../../core/theme/app_colors.dart';
// import '../../../../core/widgets/custom_button.dart';
// import '../cubit/booking_cubit.dart';
// import '../cubit/booking_state.dart';

// class CreateBookingPage extends StatefulWidget {
//   const CreateBookingPage({super.key});

//   @override
//   State<CreateBookingPage> createState() => _CreateBookingPageState();
// }

// class _CreateBookingPageState extends State<CreateBookingPage> {
//   final _formKey = GlobalKey<FormState>();
//   DateTime? _selectedDate;
//   TimeOfDay? _selectedTime;
//   int _selectedServiceId = 1;

//   final List<Map<String, dynamic>> _services = [
//     {'id': 1, 'name': 'حجز قاعة', 'icon': Icons.meeting_room_rounded},
//     {'id': 2, 'name': 'حجز استشارة', 'icon': Icons.psychology_rounded},
//     {'id': 3, 'name': 'حجز خدمة', 'icon': Icons.room_service_rounded},
//   ];

//   Future<void> _selectDate() async {
//     final date = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime.now().add(const Duration(days: 365)),
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: const ColorScheme.light(
//               primary: AppColors.primary,
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );

//     if (date != null) {
//       setState(() {
//         _selectedDate = date;
//       });
//     }
//   }

//   Future<void> _selectTime() async {
//     final time = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.now(),
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: const ColorScheme.light(
//               primary: AppColors.primary,
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );

//     if (time != null) {
//       setState(() {
//         _selectedTime = time;
//       });
//     }
//   }

//   void _createBooking() {
//     if (_formKey.currentState!.validate()) {
//       if (_selectedDate == null || _selectedTime == null) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('الرجاء اختيار التاريخ والوقت'),
//             backgroundColor: AppColors.error,
//           ),
//         );
//         return;
//       }

//       final bookingDateTime = DateTime(
//         _selectedDate!.year,
//         _selectedDate!.month,
//         _selectedDate!.day,
//         _selectedTime!.hour,
//         _selectedTime!.minute,
//       );

//       context.read<BookingCubit>().createBooking(
//             serviceId: _selectedServiceId,
//             bookingDate: bookingDateTime,
//           );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(AppStrings.createBooking),
//       ),
//       body: BlocConsumer<BookingCubit, BookingState>(
//         listener: (context, state) {
//           if (state is BookingError) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text(state.message),
//                 backgroundColor: AppColors.error,
//               ),
//             );
//           } else if (state is BookingCreateSuccess) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(
//                 content: Text(AppStrings.bookingCreatedSuccess),
//                 backgroundColor: AppColors.success,
//               ),
//             );
//             Navigator.pop(context, true);
//           }
//         },
//         builder: (context, state) {
//           return SingleChildScrollView(
//             padding: EdgeInsets.all(24.w),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     AppStrings.serviceType,
//                     style: Theme.of(context).textTheme.titleLarge,
//                   ),
                  
//                   SizedBox(height: 16.h),
                  
//                   // Service Selection
//                   ...List.generate(_services.length, (index) {
//                     final service = _services[index];
//                     return Padding(
//                       padding: EdgeInsets.only(bottom: 12.h),
//                       child: InkWell(
//                         onTap: () {
//                           setState(() {
//                             _selectedServiceId = service['id'];
//                           });
//                         },
//                         borderRadius: BorderRadius.circular(12.r),
//                         child: Container(
//                           padding: EdgeInsets.all(16.w),
//                           decoration: BoxDecoration(
//                             border: Border.all(
//                               color: _selectedServiceId == service['id']
//                                   ? AppColors.primary
//                                   : AppColors.border,
//                               width: _selectedServiceId == service['id'] ? 2 : 1,
//                             ),
//                             borderRadius: BorderRadius.circular(12.r),
//                             color: _selectedServiceId == service['id']
//                                 ? AppColors.primary.withOpacity(0.05)
//                                 : null,
//                           ),
//                           child: Row(
//                             children: [
//                               Container(
//                                 width: 48.w,
//                                 height: 48.h,
//                                 decoration: BoxDecoration(
//                                   color: _selectedServiceId == service['id']
//                                       ? AppColors.primary
//                                       : AppColors.greyLight,
//                                   borderRadius: BorderRadius.circular(12.r),
//                                 ),
//                                 child: Icon(
//                                   service['icon'],
//                                   color: _selectedServiceId == service['id']
//                                       ? AppColors.white
//                                       : AppColors.greyDark,
//                                   size: 24.sp,
//                                 ),
//                               ),
//                               SizedBox(width: 16.w),
//                               Text(
//                                 service['name'],
//                                 style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                                       color: _selectedServiceId == service['id']
//                                           ? AppColors.primary
//                                           : AppColors.textPrimary,
//                                     ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   }),
                  
//                   SizedBox(height: 24.h),
                  
//                   Text(
//                     AppStrings.bookingDate,
//                     style: Theme.of(context).textTheme.titleLarge,
//                   ),
                  
//                   SizedBox(height: 16.h),
                  
//                   // Date Selection
//                   InkWell(
//                     onTap: _selectDate,
//                     borderRadius: BorderRadius.circular(12.r),
//                     child: Container(
//                       padding: EdgeInsets.all(16.w),
//                       decoration: BoxDecoration(
//                         border: Border.all(color: AppColors.border),
//                         borderRadius: BorderRadius.circular(12.r),
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.calendar_today_rounded,
//                             color: AppColors.primary,
//                             size: 24.sp,
//                           ),
//                           SizedBox(width: 16.w),
//                           Expanded(
//                             child: Text(
//                               _selectedDate == null
//                                   ? 'اختر التاريخ'
//                                   : DateFormat('yyyy-MM-dd').format(_selectedDate!),
//                               style: Theme.of(context).textTheme.bodyLarge,
//                             ),
//                           ),
//                           Icon(
//                             Icons.arrow_forward_ios_rounded,
//                             size: 16.sp,
//                             color: AppColors.textSecondary,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
                  
//                   SizedBox(height: 16.h),
                  
//                   // Time Selection
//                   InkWell(
//                     onTap: _selectTime,
//                     borderRadius: BorderRadius.circular(12.r),
//                     child: Container(
//                       padding: EdgeInsets.all(16.w),
//                       decoration: BoxDecoration(
//                         border: Border.all(color: AppColors.border),
//                         borderRadius: BorderRadius.circular(12.r),
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.access_time_rounded,
//                             color: AppColors.primary,
//                             size: 24.sp,
//                           ),
//                           SizedBox(width: 16.w),
//                           Expanded(
//                             child: Text(
//                               _selectedTime == null
//                                   ? 'اختر الوقت'
//                                   : _selectedTime!.format(context),
//                               style: Theme.of(context).textTheme.bodyLarge,
//                             ),
//                           ),
//                           Icon(
//                             Icons.arrow_forward_ios_rounded,
//                             size: 16.sp,
//                             color: AppColors.textSecondary,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
                  
//                   SizedBox(height: 40.h),
                  
//                   CustomButton(
//                     text: AppStrings.submit,
//                     onPressed: _createBooking,
//                     isLoading: state is BookingLoading,
//                     icon: Icons.check_circle_rounded,
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/skeleton_loader.dart';
import '../../../../../core/widgets/error_state_widget.dart';
import '../cubit/booking_cubit.dart';
import '../cubit/booking_state.dart';
import '../../../../admin/presentation/cubit/admin_service_cubit.dart';
import '../../../../admin/presentation/cubit/admin_service_state.dart';

class CreateBookingPage extends StatefulWidget {
  const CreateBookingPage({super.key});

  @override
  State<CreateBookingPage> createState() => _CreateBookingPageState();
}

class _CreateBookingPageState extends State<CreateBookingPage> {
  final _formKey = GlobalKey<FormState>();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  int? _selectedServiceId;

  @override
  void initState() {
    super.initState();
    context.read<AdminServiceCubit>().loadAllServices();
  }

  Future<void> _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (date != null) {
      setState(() {
        _selectedDate = date;
      });
    }
  }

  Future<void> _selectTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (time != null) {
      setState(() {
        _selectedTime = time;
      });
    }
  }

  void _createBooking() {
    if (_formKey.currentState!.validate()) {
      if (_selectedServiceId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('الرجاء اختيار الخدمة'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      if (_selectedDate == null || _selectedTime == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('الرجاء اختيار التاريخ والوقت'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      final bookingDateTime = DateTime(
        _selectedDate!.year,
        _selectedDate!.month,
        _selectedDate!.day,
        _selectedTime!.hour,
        _selectedTime!.minute,
      );

      context.read<BookingCubit>().createBooking(
            serviceId: _selectedServiceId!,
            bookingDate: bookingDateTime,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.createBooking),
      ),
      body: BlocConsumer<BookingCubit, BookingState>(
        listener: (context, state) {
          if (state is BookingError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          } else if (state is BookingCreateSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(AppStrings.bookingCreatedSuccess),
                backgroundColor: AppColors.success,
              ),
            );
            Navigator.pop(context, true);
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(24.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.serviceType,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  
                  SizedBox(height: 16.h),
                  
                  // Service Selection from Admin Services
                  BlocBuilder<AdminServiceCubit, AdminServiceState>(
                    builder: (context, serviceState) {
                      if (serviceState is AdminServiceLoading) {
                        return Column(
                          children: List.generate(
                            3,
                            (index) => Padding(
                              padding: EdgeInsets.only(bottom: 12.h),
                              child: SkeletonLoader(
                                width: double.infinity,
                                height: 80.h,
                              ),
                            ),
                          ),
                        );
                      }

                      if (serviceState is AdminServiceError) {
                        return ErrorStateWidget(
                          message: serviceState.message,
                          onRetry: () {
                            context.read<AdminServiceCubit>().loadAllServices();
                          },
                        );
                      }

                      if (serviceState is AdminServiceLoaded) {
                        final activeServices = serviceState.services
                            .where((s) => s.isActive)
                            .toList();

                        if (activeServices.isEmpty) {
                          return Center(
                            child: Padding(
                              padding: EdgeInsets.all(32.w),
                              child: Text(
                                'لا توجد خدمات متاحة حالياً',
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ),
                          );
                        }

                        return Column(
                          children: activeServices.map((service) {
                            return TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.0, end: 1.0),
                              duration: Duration(
                                milliseconds: 300 + (activeServices.indexOf(service) * 100),
                              ),
                              curve: Curves.easeOut,
                              builder: (context, value, child) {
                                return Opacity(
                                  opacity: value,
                                  child: Transform.translate(
                                    offset: Offset(0, 20 * (1 - value)),
                                    child: child,
                                  ),
                                );
                              },
                              child: Padding(
                                padding: EdgeInsets.only(bottom: 12.h),
                                child: InkWell(
                                  onTap: () {
                                    setState(() {
                                      _selectedServiceId = service.id;
                                    });
                                  },
                                  borderRadius: BorderRadius.circular(12.r),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    padding: EdgeInsets.all(16.w),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: _selectedServiceId == service.id
                                            ? AppColors.primary
                                            : AppColors.border,
                                        width: _selectedServiceId == service.id ? 2 : 1,
                                      ),
                                      borderRadius: BorderRadius.circular(12.r),
                                      color: _selectedServiceId == service.id
                                          ? AppColors.primary.withValues(alpha:  0.05)
                                          : null,
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 48.w,
                                          height: 48.h,
                                          decoration: BoxDecoration(
                                            color: _selectedServiceId == service.id
                                                ? AppColors.primary
                                                : AppColors.greyLight,
                                            borderRadius: BorderRadius.circular(12.r),
                                          ),
                                          child: Icon(
                                            Icons.business_rounded,
                                            color: _selectedServiceId == service.id
                                                ? AppColors.white
                                                : AppColors.greyDark,
                                            size: 24.sp,
                                          ),
                                        ),
                                        SizedBox(width: 16.w),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                service.name,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .titleLarge
                                                    ?.copyWith(
                                                      color: _selectedServiceId == service.id
                                                          ? AppColors.primary
                                                          : AppColors.textPrimary,
                                                    ),
                                              ),
                                              if (service.description.isNotEmpty) ...[
                                                SizedBox(height: 4.h),
                                                Text(
                                                  service.description,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodySmall,
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ],
                                          ),
                                        ),
                                        Text(
                                          '${service.price.toStringAsFixed(2)} ر.س',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                color: AppColors.primary,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                  
                  SizedBox(height: 24.h),
                  
                  Text(
                    AppStrings.bookingDate,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  
                  SizedBox(height: 16.h),
                  
                  // Date Selection
                  InkWell(
                    onTap: _selectDate,
                    borderRadius: BorderRadius.circular(12.r),
                    child: Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.calendar_today_rounded,
                            color: AppColors.primary,
                            size: 24.sp,
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: Text(
                              _selectedDate == null
                                  ? 'اختر التاريخ'
                                  : DateFormat('yyyy-MM-dd').format(_selectedDate!),
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 16.sp,
                            color: AppColors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  SizedBox(height: 16.h),
                  
                  // Time Selection
                  InkWell(
                    onTap: _selectTime,
                    borderRadius: BorderRadius.circular(12.r),
                    child: Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.border),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.access_time_rounded,
                            color: AppColors.primary,
                            size: 24.sp,
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: Text(
                              _selectedTime == null
                                  ? 'اختر الوقت'
                                  : _selectedTime!.format(context),
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 16.sp,
                            color: AppColors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  SizedBox(height: 40.h),
                  
                  CustomButton(
                    text: AppStrings.submit,
                    onPressed: _createBooking,
                    isLoading: state is BookingLoading,
                    icon: Icons.check_circle_rounded,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}