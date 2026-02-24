import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/app_colors/app_colors.dart';
import '../../../../../core/app_text_styles/app_text_styles.dart';

class Calender extends StatelessWidget {
  const Calender({super.key});

  @override
  Widget build(BuildContext context) {
    final weekDays = ["S", "M", "T", "W", "T", "F", "S"];

    return Container(
      padding: EdgeInsets.only(top: 8.h,bottom: 8.h,left: 16.w,right: 16.w),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'September 2024',
                style: AppTextStyles.month,
              ),
              const Spacer(),
              IconButton(
                icon: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 16.sp,
                  color: AppColors.textPrimary,),
                onPressed: () {  },),
              SizedBox(width: 8.w),
              IconButton(
                icon:Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16.sp,
                  color: AppColors.textPrimary,),
                onPressed: () {  },),
            ],
          ),
          SizedBox(height: 4.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: weekDays
                .map((day) => SizedBox(
              width: 36.w,
              child: Center(
                child: Text(
                    day,
                    style:AppTextStyles.week),
              ),
            ))
                .toList(),
          ),
          SizedBox(height: 4.h),
          Divider(
            color: AppColors.border,
            height: 2.h,),
          SizedBox(height: 8.h),
          Table(
              children: List.generate(5, (rowIndex){
              return TableRow(
                  children: List.generate(7, (columnIndex){
                    final index= rowIndex * 7 + columnIndex;
                    final selectedDays = {19, 25};
                    const firstDayOffset = 0;
                    final dayNumber = index - firstDayOffset + 1;
                    final isOutsideMonth = dayNumber < 1 || dayNumber > 30;
                    final isSelected = selectedDays.contains(dayNumber);
                    return SizedBox(
                        height: 37.h,
                        child: Center(
                            child: Container(
                              width: 24.w,
                              height: 24.h,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isSelected
                                    ? AppColors.blueNormal
                                    : Colors.transparent,
                              ),
                              child: Text(
                                isOutsideMonth
                                    ? "${dayNumber < 1 ? dayNumber + 31
                                    : dayNumber - 30}" : "$dayNumber",
                                style: AppTextStyles.num.copyWith(
                                  color: isOutsideMonth
                                      ? AppColors.textSecondary
                                      : isSelected
                                      ? AppColors.white
                                      : AppColors.textPrimary,
                                  fontWeight:
                                  isSelected ? FontWeight.w700 : FontWeight.w500,
                                ),
                              ),
                            )
                        )
                    );
                  })
              );
              })
          )
        ])
    );
  }
}