import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task7/core/app_colors/app_colors.dart';
import '../../features/hotel/presentation/pages/hotel_page.dart';
import '../../features/hotel/presentation/pages/schedule_page.dart';
import '../app_text_styles/app_text_styles.dart';

class CustomBottomNav extends StatefulWidget {

  const CustomBottomNav({super.key});

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  int selectedIndex = 0;
  final pages= const [
    HotelPage(),
    SchedulePage(),
    Placeholder(),
    Placeholder()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: AppColors.backgroundColor,
      body: pages[selectedIndex],
      bottomNavigationBar: Container(
        height: 90.h,
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        decoration: const BoxDecoration(
          color: AppColors.backgroundColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            buildNavItem(0, "Home", 'assets/icons/home-2.svg'),
            buildNavItem(1, "Schedule", 'assets/icons/Icon (2).svg'),
            buildNavItem(2, "Saved", 'assets/icons/Icon (3).svg'),
            buildNavItem(3, "Profile", 'assets/icons/Icon (4).svg'),
          ],
        ),
      )
    );
  }

  Widget buildNavItem(
      int index,
      String label,
      String icon,
      ) {
    final bool isSelected = selectedIndex == index;
    return InkWell(
      borderRadius: BorderRadius.circular(20.r),
      onTap:  () => setState(() => selectedIndex = index),
      child: Container(
          height: 32.h,
          padding: EdgeInsets.symmetric(horizontal: 8.w,vertical: 4.h),
          decoration: BoxDecoration(
              color: isSelected? AppColors.border : Colors.white,
              borderRadius: BorderRadius.circular(20.r)
    ),
          child: Row(
            children: [
              SvgPicture.asset(
                icon,
                width: 24.w,
                height: 24.h,
                colorFilter: ColorFilter.mode(
                    isSelected ? AppColors.blueNormal : AppColors.textSecondary,
                    BlendMode.srcIn),
              ),
              if (isSelected) ...[
                SizedBox(width: 4.w),
                Text(
                    label,
                    style: AppTextStyles.labelSemiBold),
              ]
            ],
          )
      ),
    );
  }
}