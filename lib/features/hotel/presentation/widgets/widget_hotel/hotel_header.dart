import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/app_colors/app_colors.dart';
import '../../../../../core/app_text_styles/app_text_styles.dart';

class HotelHeader extends StatelessWidget {
  const HotelHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Current location',
                  style: AppTextStyles.smallLabel,),
                SizedBox(height: 8.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SvgPicture.asset(
                        "assets/icons/location.svg",
                        width: 20,
                        height: 20),
                    SizedBox(width: 8.w),
                    Text(
                        'Wallace, Australia',
                        style: AppTextStyles.subtitle)
                  ],
                ),
              ]),
          InkWell(
              borderRadius: BorderRadius.circular(12.r),
              child: Container(
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                        color: AppColors.border,
                        width: 1),
                  ),
                  child: Center(
                      child: SvgPicture.asset(
                          "assets/icons/notification-bing.svg",
                          width: 24.w,
                          height: 24.h)
                  )
              )
          ),
        ]
    );
  }
}
