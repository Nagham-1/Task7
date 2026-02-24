import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task7/core/app_colors/app_colors.dart';

class AppTextStyles {
  static TextStyle rate = TextStyle(
      fontSize: 12.sp,
      fontFamily: 'PlusJakartaSans-Bold',
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      letterSpacing: 0,
      height: 1.5.h
  );

  static TextStyle num = TextStyle(
      fontSize: 12.sp,
      fontFamily: 'PlusJakartaSans-Medium',
      fontWeight: FontWeight.w500,
      color: AppColors.textPrimary,
      letterSpacing: 0,
      height: 1.5.h
  );

  static TextStyle location = TextStyle(
      fontSize: 14.sp,
      fontFamily: 'PlusJakartaSans-SemiBold',
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      height: 1.5.h,
      letterSpacing: 0,
  );

  static TextStyle price = TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w700,
      color: AppColors.blueNormal,
      fontFamily: 'Inter-Bold',
      letterSpacing: 0,
      height: 1.5.h
  );

  static TextStyle smallLabel = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    fontFamily: 'Inter-Regular',
    letterSpacing: 0,
    height: 1.5.h
  );

  static TextStyle regularLabel = TextStyle(
      fontSize: 12.sp,
      fontWeight: FontWeight.w400,
      color: AppColors.textPrimary,
      fontFamily: 'Inter-Regular',
      letterSpacing: 0,
      height: 1.5.h
  );

  static TextStyle title = TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w500,
      color: AppColors.textPrimary,
      fontFamily: 'Inter-Medium',
      letterSpacing: 0,
      height: 1.5.h
  );

  static TextStyle subtitle = TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
      color: AppColors.textPrimary,
      fontFamily: 'Inter-Medium',
      letterSpacing: 0,
      height: 1.5.h
  );

  static TextStyle subLabel = TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
      color: AppColors.textSecondary,
      fontFamily: 'Inter-Medium',
      letterSpacing: 0,
      height: 1.5.h
  );

  static TextStyle seeAll = TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w500,
      color: AppColors.blueNormal,
      fontFamily: 'Inter-Medium',
      letterSpacing: 0,
      height: 1.5.h
  );

  static TextStyle titleSemiBold = TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      fontFamily: 'Inter-SemiBold',
      letterSpacing: 0,
      height: 1.5.h
  );

  static TextStyle month = TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
      fontFamily: 'Inter-SemiBold',
      letterSpacing: 0,
      height: 1.5.h
  );

  static TextStyle labelSemiBold = TextStyle(
      fontSize: 12.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.blueNormal,
      fontFamily: 'Inter-SemiBold',
      letterSpacing: 0,
      height: 1.5.h
  );

  static TextStyle week = TextStyle(
      fontSize: 12.sp,
      fontWeight: FontWeight.w500,
      color: AppColors.textPrimary,
      fontFamily: 'PlusJakartaSans-Medium',
      letterSpacing: 0,
      height: 1.5.h
  );
}