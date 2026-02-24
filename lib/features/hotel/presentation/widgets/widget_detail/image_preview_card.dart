import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ImagePreviewCard extends StatelessWidget {
  final String image;
  const ImagePreviewCard({
    super.key,
    required this.image
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: Image.asset(
        image,
        width: 98.w,
        height: 64.h,
        fit: BoxFit.cover,
      ),
    );
  }
}
