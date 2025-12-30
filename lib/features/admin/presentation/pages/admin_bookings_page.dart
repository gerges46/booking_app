import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/error_state_widget.dart';
import '../../../../core/widgets/skeleton_loader.dart';
import '../../../user/booking/presentation/widgets/pagination_widget.dart';
import '../cubit/admin_booking_cubit.dart';
import '../cubit/admin_booking_state.dart';
import '../../domain/entities/admin_booking_entity.dart';
import '../widgets/admin_booking_card.dart';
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
  String? _userName;
  List<AdminBookingEntity> _allBookings = []; //  لتخزين كل البيانات للبحث المحلي
  List<AdminBookingEntity> _filteredBookings = []; //  البيانات المفلترة
  bool _isOffline = false;
  StreamSubscription<bool>? _networkSubscription;
  
  static const int _itemsPerPage = 10;
  int _currentPage = 1;
  int get _totalPages => (_filteredBookings.length / _itemsPerPage).ceil();
  List<AdminBookingEntity> get _paginatedBookings {
    final start = (_currentPage - 1) * _itemsPerPage;
    final end = start + _itemsPerPage;
    return _filteredBookings.sublist(
      start,
      end > _filteredBookings.length ? _filteredBookings.length : end,
    );
  }

  @override
  void initState() {
    super.initState();
    context.read<AdminBookingCubit>().loadAllBookings();
    _searchController.addListener(_onSearchChanged);

    // Listen to network status changes
    _networkSubscription =
        NetworkInfo.instance.onStatusChange.listen((connected) {
      if (!mounted) return;
      setState(() {
        _isOffline = !connected;
      });
    });
  }

  //  فلترة محلية للبيانات
  void _filterBookingsLocally() {
    setState(() {
      if (_searchController.text.trim().isEmpty &&
          _userName == null &&
          _fromDate == null &&
          _toDate == null &&
          _selectedStatus == null) {
        // لا توجد فلاتر - اعرض كل البيانات
        _filteredBookings = List.from(_allBookings);
      } else {
        _filteredBookings = _allBookings.where((booking) {
          // فلترة حسب البحث
          if (_searchController.text.trim().isNotEmpty) {
            final searchLower = _searchController.text.trim().toLowerCase();
            final matchesSearch = booking.userName.toLowerCase().contains(searchLower) ||
                booking.userPhone.contains(searchLower) ||
                booking.serviceName.toLowerCase().contains(searchLower);
            if (!matchesSearch) return false;
          }

          // فلترة حسب اسم المستخدم
          if (_userName != null && _userName!.trim().isNotEmpty) {
            if (!booking.userName.toLowerCase().contains(_userName!.toLowerCase())) {
              return false;
            }
          }

          // فلترة حسب التاريخ
          if (_fromDate != null) {
            if (booking.bookingDate.isBefore(_fromDate!)) return false;
          }
          if (_toDate != null) {
            final toDateEnd = DateTime(_toDate!.year, _toDate!.month, _toDate!.day, 23, 59, 59);
            if (booking.bookingDate.isAfter(toDateEnd)) return false;
          }

          // فلترة حسب الحالة
          if (_selectedStatus != null) {
            final statusMap = {
              'Pending': AdminBookingStatus.pending,
              'Approved': AdminBookingStatus.approved,
              'Rejected': AdminBookingStatus.rejected,
            };
            if (booking.status != statusMap[_selectedStatus]) return false;
          }

          return true;
        }).toList();
      }
      //  إعادة تعيين الصفحة إلى الأولى عند الفلترة
      _currentPage = 1;
    });
  }

  void _loadPage(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    _networkSubscription?.cancel();
    super.dispose();
  }

  void _onSearchChanged() {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      _filterBookingsLocally(); //  فلترة محلية بدلاً من API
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
        _userName = result['userName'] as String?;
        // Update search controller if search was provided
        if (result['search'] != null) {
          _searchController.text = result['search'] as String;
        }
      });
      _filterBookingsLocally(); //  فلترة محلية بدلاً من API
    }
  }

  void _applyFilters() {
    //  لا نستخدم API للفلترة - نستخدم الفلترة المحلية
    _filterBookingsLocally();
  }

  void _clearFilters() {
    setState(() {
      _fromDate = null;
      _toDate = null;
      _selectedStatus = null;
      _userName = null;
      _searchController.clear();
      _currentPage = 1;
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
          if (_isOffline)
            Container(
              width: double.infinity,
              color: Colors.red.withValues(alpha: 0.1),
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
              child: Row(
                children: [
                  const Icon(
                    Icons.wifi_off_rounded,
                    color: Colors.red,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      AppStrings.checkInternet,
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          _buildSearchBar(),
          Expanded(
            child: BlocConsumer<AdminBookingCubit, AdminBookingState>(
              listener: (context, state) {
                if (state is AdminBookingLoaded) {
                  // ⭐ تحديث البيانات المحلية عند تحميل البيانات
                  setState(() {
                    _allBookings = List.from(state.bookings);
                  });
                  _filterBookingsLocally(); // تطبيق الفلترة بعد التحديث
                } else if (state is AdminBookingStatusUpdated) {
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
                    onRetry: () {
                      context.read<AdminBookingCubit>().loadAllBookings();
                    },
                  );
                }

                if (state is AdminBookingLoaded) {
                  //  تحديث البيانات المحلية دائماً عند تحميل البيانات
                  if (_allBookings.length != state.bookings.length ||
                      !_allBookings.every((b) => state.bookings.any((sb) => sb.id == b.id))) {
                    _allBookings = List.from(state.bookings);
                    _filterBookingsLocally(); // تطبيق الفلترة بعد التحديث
                  }

                  if (_filteredBookings.isEmpty) {
                    return EmptyStateWidget(
                      icon: Icons.book_outlined,
                      title: AppStrings.noBookingsYet,
                      description: AppStrings.noBookingsDescription,
                    );
                  }

                  return _buildBookingsList(_paginatedBookings);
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
        // \ عند refresh، نعيد تحميل كل البيانات من API
        await context.read<AdminBookingCubit>().loadAllBookings();
      },
      child: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final booking = bookings[index];
                return AdminBookingCard(
                  booking: booking,
                  onApprove: _isOffline
                      ? null
                      : () => _handleStatusUpdate(booking, 'Approved'),
                  onReject: _isOffline
                      ? null
                      : () => _handleStatusUpdate(booking, 'Rejected'),
                );
              },
              childCount: bookings.length,
            ),
          ),
          //  Pagination Footer
          if (_totalPages > 1)
            SliverToBoxAdapter(
              child: PaginationFooter(
                currentPage: _currentPage,
                totalPages: _totalPages,
                totalCount: _filteredBookings.length,
                loadedCount: bookings.length,
                onPageChanged: _loadPage,
              ),
            ),
          // مسافة تحت
          SliverPadding(padding: EdgeInsets.only(bottom: 80.h)),
        ],
      ),
    );
  }
}

