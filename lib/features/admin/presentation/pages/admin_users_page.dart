import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/error_state_widget.dart';
import '../../../../core/widgets/skeleton_loader.dart';
import '../cubit/admin_user_cubit.dart';
import '../cubit/admin_user_state.dart';
import '../../domain/entities/admin_user_entity.dart';
import 'add_edit_user_page.dart';

class AdminUsersPage extends StatefulWidget {
  const AdminUsersPage({super.key});

  @override
  State<AdminUsersPage> createState() => _AdminUsersPageState();
}

class _AdminUsersPageState extends State<AdminUsersPage> {
  @override
  void initState() {
    super.initState();
    context.read<AdminUserCubit>().loadAllUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.manageUsers),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              context.read<AdminUserCubit>().loadAllUsers();
            },
          ),
        ],
      ),
      body: BlocConsumer<AdminUserCubit, AdminUserState>(
        listener: (context, state) {
          if (state is AdminUserCreated) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(AppStrings.userCreatedSuccess),
                backgroundColor: AppColors.success,
              ),
            );
          } else if (state is AdminUserUpdated) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(AppStrings.userUpdatedSuccess),
                backgroundColor: AppColors.success,
              ),
            );
          } else if (state is AdminUserDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(AppStrings.userDeletedSuccess),
                backgroundColor: AppColors.success,
              ),
            );
          } else if (state is AdminUserError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is AdminUserLoading) {
            return _buildSkeletonLoading();
          }

          if (state is AdminUserError) {
            return ErrorStateWidget(
              message: state.message,
              onRetry: () {
                context.read<AdminUserCubit>().loadAllUsers();
              },
            );
          }

          if (state is AdminUserLoaded) {
            if (state.users.isEmpty) {
              return EmptyStateWidget(
                icon: Icons.people_outlined,
                title: AppStrings.noUsersYet,
                description: 'ابدأ بإضافة مستخدم جديد',
                actionText: AppStrings.addUser,
                onAction: () => _showAddEditUserBottomSheet(context),
              );
            }

            return _buildUsersList(state.users);
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddEditUserBottomSheet(context),
        icon: const Icon(Icons.add_rounded),
        label: Text(AppStrings.addUser),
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

  Widget _buildUsersList(List<AdminUserEntity> users) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<AdminUserCubit>().loadAllUsers();
      },
      child: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        itemCount: users.length,
        itemBuilder: (context, index) {
          return _buildUserCard(users[index]);
        },
      ),
    );
  }

  Widget _buildUserCard(AdminUserEntity user) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: InkWell(
        onTap: () => _showAddEditUserBottomSheet(context, user: user),
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 24.r,
                    backgroundColor: AppColors.primary.withValues(alpha:  0.1),
                    child: Text(
                      user.fullName.isNotEmpty
                          ? user.fullName[0].toUpperCase()
                          : 'U',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.fullName,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          user.email,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: user.role == 'Admin'
                          ? AppColors.primary.withValues(alpha: 0.1)
                          : AppColors.info.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: user.role == 'Admin'
                            ? AppColors.primary
                            : AppColors.info,
                        width: 1,
                      ),
                    ),
                    child: Text(
                      user.role,
                      style: TextStyle(
                        color: user.role == 'Admin'
                            ? AppColors.primary
                            : AppColors.info,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Icon(
                    Icons.phone_rounded,
                    size: 18.sp,
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    user.phoneNumber,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    size: 16.sp,
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    DateFormat('yyyy-MM-dd').format(user.createdAt),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.edit_rounded),
                    color: AppColors.primary,
                    onPressed: () => _showAddEditUserBottomSheet(
                      context,
                      user: user,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_rounded),
                    color: AppColors.rejected,
                    onPressed: () => _showDeleteDialog(context, user),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddEditUserBottomSheet(
    BuildContext context, {
    AdminUserEntity? user,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) => AddEditUserPage(user: user),
    );
  }

  Future<void> _showDeleteDialog(
    BuildContext context,
    AdminUserEntity user,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.deleteUser),
        content: Text(AppStrings.deleteUserConfirm),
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
      context.read<AdminUserCubit>().deleteUser(user.id);
    }
  }
}

