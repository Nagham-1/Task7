import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/app_colors/app_colors.dart';
import '../../../../../core/app_text_styles/app_text_styles.dart';

class MyScheduleCard extends StatelessWidget {
  final String name;
  final String image;
  final String date;
  final double price;

  const MyScheduleCard({
    super.key,
    required this.image,
    required this.name,
    required this.date,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 327.w,
      height: 99.h,
      margin: EdgeInsets.only(bottom:12.h),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child:
              Image.asset(
                  image,
                  height: 75.h,
                  width: 75.w,
                  fit: BoxFit.cover),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Row(
                children: [
                  Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style:AppTextStyles.title.copyWith(fontSize: 14),
                          overflow: TextOverflow.ellipsis,),
                        SizedBox(height: 2.h),
                        Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/calendar.svg',
                                width: 16.w,
                                height: 16.h),
                              SizedBox(width: 4.w),
                              Text(
                                  date,
                                  style: AppTextStyles.smallLabel),
                            ]
                        ),
                        SizedBox(height: 8.h),
                        Row(
                            children: [
                              Text('\$${price.toStringAsFixed(1)}',
                                  style: AppTextStyles.price),
                              SizedBox(width: 4.w),
                              Text(
                                '/night',
                                style: AppTextStyles.smallLabel,)
                            ]
                        ),
                      ]
                  ),
                  const Spacer(),
                  IconButton(
                    icon:Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 16,
                      color: AppColors.textPrimary,),
                    onPressed: () {  },),
                  const SizedBox(width: 24,),
                ],
              ),
            )
          ]
      ),
    );
  }
}
