import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../core/app_colors/app_colors.dart';

class ImageCard extends StatelessWidget {
  final bool isFavorite;
  final String image;
  final VoidCallback? onFavoriteTap;

  const ImageCard({
    super.key,
    this.onFavoriteTap,
    required this.isFavorite,
    required this.image
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: Stack(
        children: [
          Image.asset(
              image,
              height: 216.h,
              width: double.infinity,
              fit: BoxFit.cover
          ),
          Positioned(
              top: 12.h,
              right: 12.w,
              child: GestureDetector(
                onTap: onFavoriteTap,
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
                        isFavorite? AppColors.red : AppColors.textSecondary,
                        BlendMode.srcIn),),
                ),
              )
          )
        ],
      ),
    );
  }
}
