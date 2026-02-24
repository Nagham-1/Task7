import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/app_text_styles/app_text_styles.dart';

class DetailHotelInfo extends StatelessWidget {
  final String title;
  final double price;
  final String location;

  const DetailHotelInfo({
    super.key,
    required this.title,
    required this.price,
    required this.location
  });

  @override
  Widget build(BuildContext context) {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                    title,
                    style: AppTextStyles.title),
                Row(
                    children: [
                      Text(
                          '\$${price.toStringAsFixed(1)}',
                          style: AppTextStyles.price),
                      SizedBox(width: 4.w),
                      Text(
                        '/night',
                        style: AppTextStyles.smallLabel,)
                    ]
                ),
              ]
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SvgPicture.asset(
                  "assets/icons/location.svg",
                  width: 18.w,
                  height: 18.h),
              SizedBox(width: 8.w),
              Text(
                  location,
                  style: AppTextStyles.smallLabel)
            ],
          ),
        ]
    );
  }
}
