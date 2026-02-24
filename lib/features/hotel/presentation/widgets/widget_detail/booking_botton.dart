import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task7/core/app_colors/app_colors.dart';
import '../../../../../core/app_text_styles/app_text_styles.dart';

class BookingBotton extends StatelessWidget {
  const BookingBotton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.blueNormal,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r)
              ),
              elevation: 0
          ),
          child: Text(
            'Booking Now',
            style: AppTextStyles.titleSemiBold.copyWith(
                color: AppColors.white),
          )
      ),
    );
  }
}
