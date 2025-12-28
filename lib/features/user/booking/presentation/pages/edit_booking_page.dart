import 'package:booking_app/core/widgets/custom_button.dart';
import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/theme/app_colors.dart';

import '../cubit/booking_cubit.dart';
import '../cubit/booking_state.dart';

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
  late int _selectedServiceId;

  final List<Map<String, dynamic>> _services = [
    {'id': 1, 'name': 'حجز قاعة', 'icon': Icons.meeting_room_rounded},
    {'id': 2, 'name': 'حجز استشارة', 'icon': Icons.psychology_rounded},
    {'id': 3, 'name': 'حجز خدمة', 'icon': Icons.room_service_rounded},
  ];

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.booking.bookingDate;
    _selectedTime = TimeOfDay.fromDateTime(widget.booking.bookingDate);
    _selectedServiceId = 1; // Default since we don't have serviceId in entity
  }

  Future<void> _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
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
      final bookingDateTime = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        _selectedTime.hour,
        _selectedTime.minute,
      );

      context.read<BookingCubit>().updateBooking(
            id: widget.booking.id,
            serviceId: _selectedServiceId,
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

                  // Service Selection
                  ...List.generate(_services.length, (index) {
                    final service = _services[index];
                    return Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _selectedServiceId = service['id'];
                          });
                        },
                        borderRadius: BorderRadius.circular(12.r),
                        child: Container(
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: _selectedServiceId == service['id']
                                  ? AppColors.primary
                                  : AppColors.border,
                              width: _selectedServiceId == service['id'] ? 2 : 1,
                            ),
                            borderRadius: BorderRadius.circular(12.r),
                            color: _selectedServiceId == service['id']
                                ? AppColors.primary.withValues(alpha:  0.05)
                                : null,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 48.w,
                                height: 48.h,
                                decoration: BoxDecoration(
                                  color: _selectedServiceId == service['id']
                                      ? AppColors.primary
                                      : AppColors.greyLight,
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Icon(
                                  service['icon'],
                                  color: _selectedServiceId == service['id']
                                      ? AppColors.white
                                      : AppColors.greyDark,
                                  size: 24.sp,
                                ),
                              ),
                              SizedBox(width: 16.w),
                              Text(
                                service['name'],
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      color: _selectedServiceId == service['id']
                                          ? AppColors.primary
                                          : AppColors.textPrimary,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),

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