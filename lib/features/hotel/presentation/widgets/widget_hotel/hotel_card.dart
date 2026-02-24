import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task7/core/app_colors/app_colors.dart';
import '../../../../../core/app_text_styles/app_text_styles.dart';

class HotelCard extends StatefulWidget {
  final String name;
  final String image;
  final String location;
  final double rating;
  final double price;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;
  final VoidCallback onTap;

  const HotelCard({
    super.key,
    required this.image,
    required this.name,
    required this.location,
    required this.rating,
    required this.price,
    required this.onTap,
    this.isFavorite = false,
    this.onFavoriteTap,
  });

  @override
  State<HotelCard> createState() => _HotelCardState();
}

class _HotelCardState extends State<HotelCard> {
  bool isPresed = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: widget.onTap,
        onTapDown: (_){
          setState(() {
          isPresed = true;
        });},
        onTapUp: (_){
          setState(() {
            isPresed = false;
          });
        },
        onTapCancel: (){
          setState(() {
            isPresed = false;
          });
        },
        child: Container(
          width: 257.w,
          margin: EdgeInsets.only(right: 16.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          border: Border.all(
                            color: isPresed? AppColors.blackNormal : Colors.transparent,
                              width: 2.w)
                      ),
                      child:
                      Image.asset(
                          widget.image,
                          height: 182.h,
                          width: double.infinity,
                          fit: BoxFit.cover
                      ),
                    ),
                    Positioned(
                        top: 10.h,
                        right: 10.w,
                        child: GestureDetector(
                          onTap: widget.onFavoriteTap,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle
                          ),
                          child: SvgPicture.asset(
                            "assets/icons/favorite.svg",
                            width: 20.w,
                            height: 20.h,
                            colorFilter: ColorFilter.mode(
                                widget.isFavorite? AppColors.red : AppColors.textSecondary,
                                BlendMode.srcIn),),
                        ),
                        )
                    )
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                        children: [
                      Text(widget.name,
                          style:AppTextStyles.subtitle),
                      const Spacer(),
                      SvgPicture.asset(
                          "assets/icons/Icon.svg",
                          width: 20.w,
                          height: 20.h),
                      SizedBox(width: 4.w),
                      Text(widget.rating.toString(),
                          style: AppTextStyles.rate),
                    ]
                    ),
                    SizedBox(height: 1.h),
                    Text(widget.location,
                        style: AppTextStyles.smallLabel),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Text('\$${widget.price.toStringAsFixed(1)}',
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
      )
    );
  }
}
