import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/app_text_styles/app_text_styles.dart';

class PopularHotelCard extends StatelessWidget {
  final String name;
  final String image;
  final String location;
  final double rating;
  final double price;

  const PopularHotelCard({
    super.key,
    required this.image,
    required this.name,
    required this.location,
    required this.rating,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 108.h,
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
                height: 84.h,
                width: 84.w,
                fit: BoxFit.cover),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            style:AppTextStyles.subtitle,
                            overflow: TextOverflow.ellipsis,),
                        ),
                        const Spacer(),
                        SvgPicture.asset(
                            "assets/icons/Icon.svg",
                            width: 20.w,
                            height: 20),
                        SizedBox(width: 4.w),
                        Text(rating.toString(),
                            style: AppTextStyles.rate),
                        SizedBox(width: 24.w),
                      ]
                  ),
                  SizedBox(height: 2.h),
                  Text(location,
                      style: AppTextStyles.smallLabel),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Text('\$${price.toStringAsFixed(1)}',
                          style: AppTextStyles.price),
                      SizedBox(width: 4.w),
                      Text('/night',
                          style: AppTextStyles.smallLabel,)
                    ],
                  ),
                ],
              ),
            )
          ]
      ),
    );
  }
}
