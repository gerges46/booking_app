import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';

class BookingFiltersPage extends StatefulWidget {
  final DateTime? fromDate;
  final DateTime? toDate;
  final String? status;

  const BookingFiltersPage({
    super.key,
    this.fromDate,
    this.toDate,
    this.status,
  });

  @override
  State<BookingFiltersPage> createState() => _BookingFiltersPageState();
}

class _BookingFiltersPageState extends State<BookingFiltersPage> {
  late DateTime? _fromDate;
  late DateTime? _toDate;
  late String? _selectedStatus;
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _userNameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _fromDate = widget.fromDate;
    _toDate = widget.toDate;
    _selectedStatus = widget.status;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _userNameController.dispose();
    super.dispose();
  }

  Future<void> _selectFromDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _fromDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: AppColors.primary),
          ),
          child: child!,
        );
      },
    );

    if (date != null) {
      setState(() {
        _fromDate = date;
        if (_toDate != null && _toDate!.isBefore(_fromDate!)) {
          _toDate = null;
        }
      });
    }
  }

  Future<void> _selectToDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _toDate ?? (_fromDate ?? DateTime.now()),
      firstDate: _fromDate ?? DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: AppColors.primary),
          ),
          child: child!,
        );
      },
    );

    if (date != null) {
      setState(() {
        _toDate = date;
      });
    }
  }

  String? _validateSearch(String? value) {
    if (value != null && value.trim().isNotEmpty) {
      // التحقق من أن النص يحتوي على أحرف صالحة (ليس فقط مسافات أو رموز خاصة)
      final trimmed = value.trim();
      if (trimmed.length < 2) {
        return 'يجب أن يكون البحث على الأقل حرفين';
      }
      // التحقق من أن النص يحتوي على أحرف عربية أو إنجليزية أو أرقام
      final hasValidChars = RegExp(r'[أ-يa-zA-Z0-9]').hasMatch(trimmed);
      if (!hasValidChars) {
        return 'يجب أن يحتوي البحث على أحرف أو أرقام صالحة';
      }
    }
    return null;
  }

  String? _validateUserName(String? value) {
    if (value != null && value.trim().isNotEmpty) {
      final trimmed = value.trim();
      if (trimmed.length < 2) {
        return 'يجب أن يكون اسم المستخدم على الأقل حرفين';
      }
      final hasValidChars = RegExp(r'[أ-يa-zA-Z0-9]').hasMatch(trimmed);
      if (!hasValidChars) {
        return 'يجب أن يحتوي اسم المستخدم على أحرف أو أرقام صالحة';
      }
    }
    return null;
  }

  void _applyFilters() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(context, {
        'fromDate': _fromDate,
        'toDate': _toDate,
        'status': _selectedStatus,
        'search': _searchController.text.trim().isEmpty
            ? null
            : _searchController.text.trim(),
        'userName': _userNameController.text.trim().isEmpty
            ? null
            : _userNameController.text.trim(),
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.filters),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _fromDate = null;
                _toDate = null;
                _selectedStatus = null;
                _searchController.clear();
                _userNameController.clear();
              });
            },
            child: Text(AppStrings.clearFilters),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: ElevatedButton(
            onPressed: _applyFilters,
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 16.h),
            ),
            child: Text(AppStrings.applyFilters),
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(16.w),
          children: [
            // Search Field
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'البحث',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 16.h),
                    TextFormField(
                      controller: _searchController,
                      validator: _validateSearch,
                      decoration: InputDecoration(
                        hintText: 'البحث بالاسم أو رقم الهاتف',
                        prefixIcon: Icon(
                          Icons.search_rounded,
                          color: AppColors.primary,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        errorMaxLines: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.h),
            // User Name Field
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'اسم المستخدم',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 16.h),
                    TextFormField(
                      controller: _userNameController,
                      validator: _validateUserName,
                      decoration: InputDecoration(
                        hintText: 'أدخل اسم المستخدم',
                        prefixIcon: Icon(
                          Icons.person_outline_rounded,
                          color: AppColors.primary,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        errorMaxLines: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.h),
            // Date Range
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'نطاق التاريخ',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 16.h),
                    InkWell(
                      onTap: _selectFromDate,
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
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    AppStrings.from,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                                  Text(
                                    _fromDate == null
                                        ? 'اختر التاريخ'
                                        : DateFormat(
                                            'yyyy-MM-dd',
                                          ).format(_fromDate!),
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyLarge,
                                  ),
                                ],
                              ),
                            ),
                            if (_fromDate != null)
                              IconButton(
                                icon: const Icon(Icons.clear_rounded),
                                onPressed: () {
                                  setState(() {
                                    _fromDate = null;
                                  });
                                },
                              ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    InkWell(
                      onTap: _selectToDate,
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
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    AppStrings.to,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                                  Text(
                                    _toDate == null
                                        ? 'اختر التاريخ'
                                        : DateFormat(
                                            'yyyy-MM-dd',
                                          ).format(_toDate!),
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyLarge,
                                  ),
                                ],
                              ),
                            ),
                            if (_toDate != null)
                              IconButton(
                                icon: const Icon(Icons.clear_rounded),
                                onPressed: () {
                                  setState(() {
                                    _toDate = null;
                                  });
                                },
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.h),
            // Status Filter
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'الحالة',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 16.h),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedStatus,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        hintText: AppStrings.allStatuses,
                      ),
                      items: [
                        DropdownMenuItem<String>(
                          value: null,
                          child: Text(AppStrings.allStatuses),
                        ),
                        DropdownMenuItem<String>(
                          value: 'Pending',
                          child: Text('قيد الانتظار'),
                        ),
                        DropdownMenuItem<String>(
                          value: 'Approved',
                          child: Text('مقبول'),
                        ),
                        DropdownMenuItem<String>(
                          value: 'Rejected',
                          child: Text('مرفوض'),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedStatus = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
