import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task7/features/hotel/presentation/widgets/widget_schedule/calender.dart';
import 'package:task7/features/hotel/presentation/widgets/widget_schedule/my_schedule_card.dart';
import 'package:task7/features/hotel/presentation/widgets/widget_schedule/schedule_header.dart';
import '../../../../core/app_text_styles/app_text_styles.dart';

class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    final schedules = [
      MyScheduleCard(
        image: 'assets/images/image.png',
        name: 'The Aston Vill Hotel',
        date: '19 March 2024',
        price: 200.7,),
      MyScheduleCard(
        image: 'assets/images/image3.png',
        name: 'Golden Palace Hotel',
        date: '25 March 2024',
        price: 175.9,),
    ];

    return Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: EdgeInsets.only(top: 68.h,left: 24.w,right: 24.w),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ScheduleHeader(),
                SizedBox(height: 24.h),
                Calender(),
                SizedBox(height: 16.h),
                Text(
                  'My Schedule',
                  style: AppTextStyles.title.copyWith(fontSize: 18),
                ),
                Expanded(
                  child: ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: schedules.length,
                    itemBuilder: (context, index) {
                      return schedules[index];
                    },
                  ),
                ),
            ]
          )
      )
    );
  }
}
