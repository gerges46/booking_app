// lib/features/user/booking/presentation/widgets/pagination_widget.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/app_colors.dart';

// ═══════════════════════════════════════════════════════════════════════════
// 📄 ويدجت الترقيم - على الطريقة المصرية 🇪🇬
// ═══════════════════════════════════════════════════════════════════════════
class EnhancedPaginationWidget extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final Function(int) onPageChanged;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? backgroundColor;
  final Color? textColor;

  const EnhancedPaginationWidget({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
    this.activeColor,
    this.inactiveColor,
    this.backgroundColor,
    this.textColor,
  });

  List<int> _getVisiblePages() {
    // لو الصفحات قليلة، اعرضهم كلهم
    if (totalPages <= 5) {
      return List.generate(totalPages, (index) => index + 1);
    }

    List<int> pages = [];
    
    // دايماً اعرض الصفحة الأولى
    pages.add(1);
    
    // احسب الصفحات حوالين الصفحة الحالية
    int start = currentPage - 1;
    int end = currentPage + 1;
    
    // لو قريبين من الأول أو الآخر، عدل الرينج
    if (start <= 2) {
      start = 2;
      end = 4;
    } else if (end >= totalPages - 1) {
      start = totalPages - 3;
      end = totalPages - 1;
    }
    
    // حط نقط لو في مسافة
    if (start > 2) {
      pages.add(-1); // -1 معناها نقط (...)
    }
    
    // حط الصفحات اللي حوالين الصفحة الحالية
    for (int i = start; i <= end && i < totalPages; i++) {
      if (i > 1) pages.add(i);
    }
    
    // حط نقط تاني لو في مسافة
    if (end < totalPages - 1) {
      pages.add(-1);
    }
    
    // دايماً اعرض الصفحة الأخيرة
    if (!pages.contains(totalPages)) {
      pages.add(totalPages);
    }
    
    return pages;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeColorValue = activeColor ?? AppColors.primary;
    final inactiveColorValue = inactiveColor ?? 
        (isDark ? AppColors.cardDark : AppColors.primarySoft.withValues(alpha: 0.3));
    final textColorValue = textColor ?? 
        (isDark ? AppColors.textPrimaryDark : AppColors.textPrimary);

    // لو صفحة واحدة بس، ما تعرضش حاجة
    if (totalPages <= 1) return const SizedBox.shrink();

    final visiblePages = _getVisiblePages();

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
      decoration: BoxDecoration(
        color: backgroundColor ?? (isDark ? AppColors.cardDark : AppColors.white),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isDark 
              ? AppColors.borderDark.withValues(alpha: 0.2)
              : AppColors.border.withValues(alpha: 0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark 
                ? Colors.black.withValues(alpha: 0.25)
                : AppColors.primary.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // زرار السابق
          _PaginationButton(
            isActive: currentPage > 1,
            onTap: currentPage > 1 ? () => onPageChanged(currentPage - 1) : null,
            backgroundColor: inactiveColorValue,
            isDark: isDark,
            child: Icon(
              Icons.chevron_right_rounded, // يمين عشان عربي
              size: 20.sp,
              color: currentPage > 1 
                  ? textColorValue 
                  : textColorValue.withValues(alpha: 0.3),
            ),
          ),
          
          SizedBox(width: 8.w),
          
          // أرقام الصفحات
          ...visiblePages.map((page) {
            if (page == -1) {
              // نقط
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Text(
                  '...',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: textColorValue.withValues(alpha: 0.5),
                  ),
                ),
              );
            }
            
            final isActive = page == currentPage;
            
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: _PaginationButton(
                isActive: isActive,
                onTap: () => onPageChanged(page),
                backgroundColor: isActive ? activeColorValue : inactiveColorValue,
                isDark: isDark,
                isActivePage: isActive,
                child: Text(
                  '$page',
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                    color: isActive ? Colors.white : textColorValue,
                  ),
                ),
              ),
            );
          }),
          
          SizedBox(width: 8.w),
          
          // زرار التالي
          _PaginationButton(
            isActive: currentPage < totalPages,
            onTap: currentPage < totalPages 
                ? () => onPageChanged(currentPage + 1) 
                : null,
            backgroundColor: inactiveColorValue,
            isDark: isDark,
            child: Icon(
              Icons.chevron_left_rounded, // شمال عشان عربي
              size: 20.sp,
              color: currentPage < totalPages 
                  ? textColorValue 
                  : textColorValue.withValues(alpha: 0.3),
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// 🔘 زرار الصفحة
// ═══════════════════════════════════════════════════════════════════════════
class _PaginationButton extends StatelessWidget {
  final bool isActive;
  final VoidCallback? onTap;
  final Widget child;
  final Color backgroundColor;
  final bool isDark;
  final bool isActivePage;

  const _PaginationButton({
    required this.isActive,
    required this.onTap,
    required this.child,
    required this.backgroundColor,
    required this.isDark,
    this.isActivePage = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44.w,
      height: 44.w,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: isActivePage 
              ? backgroundColor 
              : (isDark 
                  ? AppColors.borderDark.withValues(alpha: 0.2) 
                  : AppColors.border.withValues(alpha: 0.4)),
          width: 1,
        ),
        boxShadow: isActivePage ? [
          BoxShadow(
            color: backgroundColor.withValues(alpha: 0.35),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ] : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10.r),
          splashColor: AppColors.primary.withValues(alpha: 0.2),
          highlightColor: AppColors.primary.withValues(alpha: 0.1),
          child: Center(child: child),
        ),
      ),
    );
  }
}


class PaginationFooter extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final int totalCount;
  final int loadedCount;
  final Function(int) onPageChanged;

  const PaginationFooter({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.totalCount,
    required this.loadedCount,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        // معلومات الإحصائيات
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 18.w),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary.withValues(alpha: isDark ? 0.1 : 0.06),
                AppColors.primaryDark.withValues(alpha: isDark ? 0.06 : 0.04),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.2),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.description_outlined,
                size: 16.sp,
                color: AppColors.primary,
              ),
              SizedBox(width: 8.w),
              Text(
                'عرض $loadedCount من $totalCount حجز',
                style: TextStyle(
                  fontSize: 13.sp,
                  color: isDark 
                      ? AppColors.textSecondaryDark 
                      : AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        
        // ويدجت الترقيم
        EnhancedPaginationWidget(
          currentPage: currentPage,
          totalPages: totalPages,
          onPageChanged: onPageChanged,
        ),
      ],
    );
  }
}