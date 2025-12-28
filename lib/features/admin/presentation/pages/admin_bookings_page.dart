import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/error_state_widget.dart';
import '../../../../core/widgets/skeleton_loader.dart';
import '../../../../core/widgets/status_chip.dart';
import '../cubit/admin_booking_cubit.dart';
import '../cubit/admin_booking_state.dart';
import '../../domain/entities/admin_booking_entity.dart';
import 'booking_filters_page.dart';

class AdminBookingsPage extends StatefulWidget {
  const AdminBookingsPage({super.key});

  @override
  State<AdminBookingsPage> createState() => _AdminBookingsPageState();
}

class _AdminBookingsPageState extends State<AdminBookingsPage> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounceTimer;
  DateTime? _fromDate;
  DateTime? _toDate;
  String? _selectedStatus;

  @override
  void initState() {
    super.initState();
    context.read<AdminBookingCubit>().loadAllBookings();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      _applyFilters();
    });
  }

  Future<void> _openFilters() async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (_) => BookingFiltersPage(
          fromDate: _fromDate,
          toDate: _toDate,
          status: _selectedStatus,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        _fromDate = result['fromDate'] as DateTime?;
        _toDate = result['toDate'] as DateTime?;
        _selectedStatus = result['status'] as String?;
      });
      _applyFilters();
    }
  }

  void _applyFilters() {
    context.read<AdminBookingCubit>().loadFilteredBookings(
          fromDate: _fromDate,
          toDate: _toDate,
          status: _selectedStatus,
          search: _searchController.text.isEmpty ? null : _searchController.text,
        );
  }

  void _clearFilters() {
    setState(() {
      _fromDate = null;
      _toDate = null;
      _selectedStatus = null;
      _searchController.clear();
    });
    context.read<AdminBookingCubit>().loadAllBookings();
  }

  Future<void> _handleStatusUpdate(
    AdminBookingEntity booking,
    String status,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          status == 'Approved'
              ? AppStrings.approveBooking
              : AppStrings.rejectBooking,
        ),
        content: Text(
          status == 'Approved'
              ? AppStrings.approveConfirm
              : AppStrings.rejectConfirm,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: status == 'Approved'
                  ? AppColors.approved
                  : AppColors.rejected,
            ),
            child: Text(status == 'Approved' ? AppStrings.approve : AppStrings.reject),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      context.read<AdminBookingCubit>().updateBookingStatus(booking.id, status);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.manageBookings),
        actions: [
          if (_fromDate != null || _toDate != null || _selectedStatus != null)
            IconButton(
              icon: const Icon(Icons.clear_all_rounded),
              onPressed: _clearFilters,
              tooltip: AppStrings.clearFilters,
            ),
          IconButton(
            icon: const Icon(Icons.filter_list_rounded),
            onPressed: _openFilters,
            tooltip: AppStrings.filters,
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          Expanded(
            child: BlocConsumer<AdminBookingCubit, AdminBookingState>(
              listener: (context, state) {
                if (state is AdminBookingStatusUpdated) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        state.updatedBooking.status == AdminBookingStatus.approved
                            ? AppStrings.bookingApprovedSuccess
                            : AppStrings.bookingRejectedSuccess,
                      ),
                      backgroundColor: AppColors.success,
                    ),
                  );
                } else if (state is AdminBookingError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: AppColors.error,
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state is AdminBookingLoading) {
                  return _buildSkeletonLoading();
                }

                if (state is AdminBookingError) {
                  return ErrorStateWidget(
                    message: state.message,
                    onRetry: _applyFilters,
                  );
                }

                if (state is AdminBookingLoaded) {
                  if (state.bookings.isEmpty) {
                    return EmptyStateWidget(
                      icon: Icons.book_outlined,
                      title: AppStrings.noBookingsYet,
                      description: AppStrings.noBookingsDescription,
                    );
                  }

                  return _buildBookingsList(state.bookings);
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:  0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'البحث بالاسم أو رقم الهاتف',
          prefixIcon: const Icon(Icons.search_rounded),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear_rounded),
                  onPressed: () {
                    _searchController.clear();
                    _applyFilters();
                  },
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      ),
    );
  }

  Widget _buildSkeletonLoading() {
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      itemCount: 5,
      itemBuilder: (context, index) => const SkeletonCard(),
    );
  }

  Widget _buildBookingsList(List<AdminBookingEntity> bookings) {
    return RefreshIndicator(
      onRefresh: () async {
        _applyFilters();
      },
      child: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        itemCount: bookings.length,
        itemBuilder: (context, index) {
          return _buildBookingCard(bookings[index]);
        },
      ),
    );
  }

  Widget _buildBookingCard(AdminBookingEntity booking) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: InkWell(
        onTap: () {
          // Show booking details
        },
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          booking.userName,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        SizedBox(height: 4.h),
                        Row(
                          children: [
                            Icon(
                              Icons.phone_rounded,
                              size: 16.sp,
                              color: AppColors.textSecondary,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              booking.userPhone,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  StatusChip(status: booking.status),
                ],
              ),
              Divider(height: 24.h),
              Row(
                children: [
                  Icon(
                    Icons.business_rounded,
                    size: 18.sp,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      booking.serviceName,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    size: 18.sp,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    DateFormat('yyyy-MM-dd HH:mm').format(booking.bookingDate),
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              if (booking.status == AdminBookingStatus.pending) ...[
                Divider(height: 24.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton.icon(
                      onPressed: () => _handleStatusUpdate(
                        booking,
                        'Rejected',
                      ),
                      icon: const Icon(Icons.cancel_rounded),
                      label: Text(AppStrings.reject),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.rejected,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    ElevatedButton.icon(
                      onPressed: () => _handleStatusUpdate(
                        booking,
                        'Approved',
                      ),
                      icon: const Icon(Icons.check_rounded),
                      label: Text(AppStrings.approve),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.approved,
                        foregroundColor: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

