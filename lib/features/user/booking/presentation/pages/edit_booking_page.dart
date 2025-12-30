import 'package:booking_app/core/widgets/custom_button.dart';
import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/skeleton_loader.dart';
import '../../../../../core/widgets/error_state_widget.dart';

import '../cubit/booking_cubit.dart';
import '../cubit/booking_state.dart';
import '../cubit/user_service_cubit.dart';
import '../cubit/user_service_state.dart';

class EditBookingPage extends StatefulWidget {
  final BookingEntity booking;

  const EditBookingPage({
    super.key,
    required this.booking,
  });

  @override
  State<EditBookingPage> createState() => _EditBookingPageState();
}

class _EditBookingPageState extends State<EditBookingPage> {
  final _formKey = GlobalKey<FormState>();
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  int? _selectedServiceId;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.booking.bookingDate;
    _selectedTime = TimeOfDay.fromDateTime(widget.booking.bookingDate);
    // Load user services
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<UserServiceCubit>().loadUserServices();
      }
    });
  }

  Future<void> _selectDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    // Use the earlier date between today and the original booking date
    final firstDate = _selectedDate.isBefore(today) ? _selectedDate : today;
    
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: firstDate,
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
      initialTime: _selectedTime,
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

  void _updateBooking() {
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

      final bookingDateTime = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        _selectedTime.hour,
        _selectedTime.minute,
      );

      context.read<BookingCubit>().updateBooking(
            id: widget.booking.id,
            serviceId: _selectedServiceId!,
            bookingDate: bookingDateTime,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.editBooking),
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
          } else if (state is BookingUpdateSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(AppStrings.bookingUpdatedSuccess),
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
                  // Status Badge
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    decoration: BoxDecoration(
                      color: AppColors.pending.withValues(alpha:  0.1),
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(color: AppColors.pending),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.pending_rounded, color: AppColors.pending, size: 16.sp),
                        SizedBox(width: 8.w),
                        Text(
                          'حجز #${widget.booking.id} - ${AppStrings.pending}',
                          style: TextStyle(
                            color: AppColors.pending,
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 24.h),

                  Text(
                    AppStrings.serviceType,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),

                  SizedBox(height: 16.h),

                  // Service Selection from User Booking Services
                  BlocBuilder<UserServiceCubit, UserServiceState>(
                    builder: (context, serviceState) {
                      if (serviceState is UserServiceLoading) {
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

                      if (serviceState is UserServiceError) {
                        return ErrorStateWidget(
                          message: serviceState.message,
                          onRetry: () {
                            context.read<UserServiceCubit>().loadUserServices();
                          },
                        );
                      }

                      if (serviceState is UserServiceLoaded) {
                        final services = serviceState.services;

                        if (services.isEmpty) {
                          return Center(
                            child: Padding(
                              padding: EdgeInsets.all(32.w),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.inbox_rounded,
                                    size: 64.sp,
                                    color: AppColors.grey,
                                  ),
                                  SizedBox(height: 16.h),
                                  Text(
                                    'لا توجد خدمات متاحة حالياً',
                                    style: Theme.of(context).textTheme.bodyLarge,
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        // Set default selected service if not set
                        if (_selectedServiceId == null && services.isNotEmpty) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            if (mounted) {
                              setState(() {
                                _selectedServiceId = services.first.id;
                              });
                            }
                          });
                        }

                        return Column(
                          children: services.map((service) {
                            return TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.0, end: 1.0),
                              duration: Duration(
                                milliseconds: 300 + (services.indexOf(service) * 100),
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
                                            : Theme.of(context).dividerColor,
                                        width: _selectedServiceId == service.id ? 2 : 1,
                                      ),
                                      borderRadius: BorderRadius.circular(12.r),
                                      color: _selectedServiceId == service.id
                                          ? AppColors.primary.withValues(alpha: 0.1)
                                          : Theme.of(context).cardColor,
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
                                          child: Text(
                                            service.name,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleLarge
                                                ?.copyWith(
                                                  color: _selectedServiceId == service.id
                                                      ? AppColors.primary
                                                      : Theme.of(context).textTheme.titleLarge?.color,
                                                  fontWeight: _selectedServiceId == service.id
                                                      ? FontWeight.bold
                                                      : FontWeight.w500,
                                                ),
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
                              DateFormat('yyyy-MM-dd').format(_selectedDate),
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
                              _selectedTime.format(context),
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
                    text: AppStrings.save,
                    onPressed: _updateBooking,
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