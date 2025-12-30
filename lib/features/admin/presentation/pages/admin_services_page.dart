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
import '../cubit/admin_service_cubit.dart';
import '../cubit/admin_service_state.dart';
import '../../domain/entities/admin_service_entites.dart';
import 'add_edit_service_page.dart';

class AdminServicesPage extends StatefulWidget {
  const AdminServicesPage({super.key});

  @override
  State<AdminServicesPage> createState() => _AdminServicesPageState();
}

class _AdminServicesPageState extends State<AdminServicesPage> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounceTimer;
  List<ServiceEntity> _allServices = [];
  List<ServiceEntity> _filteredServices = [];

  @override
  void initState() {
    super.initState();
    context.read<AdminServiceCubit>().loadAllServices();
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
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      _filterServicesLocally();
    });
  }

  void _filterServicesLocally() {
    setState(() {
      if (_searchController.text.trim().isEmpty) {
        _filteredServices = List.from(_allServices);
      } else {
        final searchLower = _searchController.text.trim().toLowerCase();
        _filteredServices = _allServices.where((service) {
          return service.name.toLowerCase().contains(searchLower) ||
              service.description.toLowerCase().contains(searchLower) ||
              service.price.toString().contains(searchLower);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.manageServices),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              context.read<AdminServiceCubit>().loadAllServices();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          buildSearchBar(),
          Expanded(
            child: BlocConsumer<AdminServiceCubit, AdminServiceState>(
              listener: (context, state) {
                if (state is AdminServiceLoaded) {
                  setState(() {
                    _allServices = List.from(state.services);
                  });
                  _filterServicesLocally();
                } else if (state is AdminServiceCreated) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(AppStrings.serviceCreatedSuccess),
                      backgroundColor: AppColors.success,
                    ),
                  );
                } else if (state is AdminServiceUpdated) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(AppStrings.serviceUpdatedSuccess),
                      backgroundColor: AppColors.success,
                    ),
                  );
                } else if (state is AdminServiceDeleted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(AppStrings.serviceDeletedSuccess),
                      backgroundColor: AppColors.success,
                    ),
                  );
                } else if (state is AdminServiceError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: AppColors.error,
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state is AdminServiceLoading) {
                  return _buildSkeletonLoading();
                }

                if (state is AdminServiceError) {
                  return ErrorStateWidget(
                    message: state.message,
                    onRetry: () {
                      context.read<AdminServiceCubit>().loadAllServices();
                    },
                  );
                }

                if (state is AdminServiceLoaded) {
                  if (_allServices.isEmpty && state.services.isNotEmpty) {
                    _allServices = List.from(state.services);
                    _filteredServices = List.from(state.services);
                  }

                  if (_filteredServices.isEmpty) {
                    return EmptyStateWidget(
                      icon: Icons.business_outlined,
                      title: AppStrings.noServicesYet,
                      description: 'ابدأ بإضافة خدمة جديدة',
                      actionText: AppStrings.addService,
                      onAction: () => _showAddEditServiceBottomSheet(context),
                    );
                  }

                  return _buildServicesList(_filteredServices);
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddEditServiceBottomSheet(context),
        icon: const Icon(Icons.add_rounded),
        label: Text(AppStrings.addService),
      ),
    );
  }

  Widget buildSearchBar() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'البحث بالاسم أو الوصف أو السعر',
          prefixIcon: const Icon(Icons.search_rounded),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear_rounded),
                  onPressed: () {
                    _searchController.clear();
                    _filterServicesLocally();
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

  Widget _buildServicesList(List<ServiceEntity> services) {
    return RefreshIndicator(
      onRefresh: () async {
        await context.read<AdminServiceCubit>().loadAllServices();
      },
      child: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        itemCount: services.length,
        itemBuilder: (context, index) {
          return _buildServiceCard(services[index]);
        },
      ),
    );
  }

  Widget _buildServiceCard(ServiceEntity service) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: InkWell(
        onTap: () => _showAddEditServiceBottomSheet(context, service: service),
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
                          service.name,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          '${service.price.toStringAsFixed(2)} ر.س',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: service.isActive
                          ? AppColors.approved.withValues(alpha:  0.1)
                          : AppColors.rejected.withValues(alpha:  0.1),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: service.isActive
                            ? AppColors.approved
                            : AppColors.rejected,
                        width: 1,
                      ),
                    ),
                    child: Text(
                      service.isActive ? AppStrings.active : AppStrings.inactive,
                      style: TextStyle(
                        color: service.isActive
                            ? AppColors.approved
                            : AppColors.rejected,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              if (service.description.isNotEmpty) ...[
                SizedBox(height: 12.h),
                Text(
                  service.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              SizedBox(height: 12.h),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    size: 16.sp,
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    DateFormat('yyyy-MM-dd').format(service.createdAt),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.edit_rounded),
                    color: AppColors.primary,
                    onPressed: () => _showAddEditServiceBottomSheet(
                      context,
                      service: service,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_rounded),
                    color: AppColors.rejected,
                    onPressed: () => _showDeleteDialog(context, service),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddEditServiceBottomSheet(
    BuildContext context, {
    ServiceEntity? service,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) => AddEditServicePage(service: service),
    );
  }

  Future<void> _showDeleteDialog(BuildContext context, ServiceEntity service) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.deleteService),
        content: Text(AppStrings.deleteServiceConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.rejected,
            ),
            child: Text(AppStrings.delete),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      context.read<AdminServiceCubit>().deleteService(service.id);
    }
  }
}

