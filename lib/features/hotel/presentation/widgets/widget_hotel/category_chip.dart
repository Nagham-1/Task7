import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/app_colors/app_colors.dart';
import '../../../../../core/app_text_styles/app_text_styles.dart';

class CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final String icon;
  final VoidCallback onTap;
  const CategoryChip({
    super.key,
    required this.selected,
    required this.onTap,
    required this.icon,
    required this.label
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8.r),
        child: Container(
            height: 37.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            decoration: BoxDecoration(
                color: selected ? AppColors.blueNormal : AppColors.background,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: selected ? AppColors.blueNormal : AppColors.background,
                )
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  icon,
                  width: 20.w,
                  height: 20.h,
                  colorFilter: ColorFilter.mode(
                      selected? Colors.white : AppColors.textSecondary,
                      BlendMode.srcIn),
                ),
                SizedBox(width: 6.w),
                Text(
                    label,
                    style: AppTextStyles.num.copyWith(
                      color: selected ? Colors.white : AppColors.textSecondary,
                    )
                ),
              ],
            )
        )
    );
  }
}
