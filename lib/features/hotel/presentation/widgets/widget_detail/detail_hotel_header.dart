import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/app_colors/app_colors.dart';
import '../../../../../core/app_text_styles/app_text_styles.dart';

class DetailHotelHeader extends StatelessWidget {
  const DetailHotelHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () => Navigator.pop(context),
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                    color: AppColors.border,
                    width: 1.w),
              ),
              child: Center(
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 24.sp,)
              )
          ),
        ),
        Center(
          child: Text(
            'Detail',
            style: AppTextStyles.titleSemiBold,
          ),
        ),
        InkWell(
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                      color: AppColors.border,
                      width: 1.w),
                ),
                child: Center(
                  child: SvgPicture.asset(
                      'assets/icons/options.svg',
                      width: 24.w,
                      height: 24.h),
                )
            )
        ),
      ],
    );
  }
}
