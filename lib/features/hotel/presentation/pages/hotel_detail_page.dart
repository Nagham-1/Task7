import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task7/features/hotel/presentation/widgets/widget_detail/booking_botton.dart';
import 'package:task7/features/hotel/presentation/widgets/widget_detail/description.dart';
import 'package:task7/features/hotel/presentation/widgets/widget_detail/detail_category_chip.dart';
import 'package:task7/features/hotel/presentation/widgets/widget_detail/detail_hotel_header.dart';
import 'package:task7/features/hotel/presentation/widgets/widget_detail/detail_hotel_info.dart';
import 'package:task7/features/hotel/presentation/widgets/widget_detail/image_card.dart';
import 'package:task7/features/hotel/presentation/widgets/widget_detail/image_preview_card.dart';
import '../../../../core/app_text_styles/app_text_styles.dart';

class HotelDetailPage extends StatefulWidget {
  const HotelDetailPage({super.key});

  @override
  State<HotelDetailPage> createState() => HotelDetailPageState();
}

class HotelDetailPageState extends State<HotelDetailPage> {
  bool isFavorite = true;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.only(top: 68.h, left: 24.w, right: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DetailHotelHeader(),
            SizedBox(height: 24.h),
            ImageCard(
                isFavorite: isFavorite,
                onFavoriteTap: (){
                  setState(() {
                    isFavorite = !isFavorite;
                  });
                },
                image:'assets/images/image.png'
            ),
            SizedBox(height: 16.h),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DetailCategoryChip(
                      icon: 'assets/icons/wifi-square.svg',
                      label: 'Free Wifi'),
                  DetailCategoryChip(
                      icon: 'assets/icons/coffee.svg',
                      label: 'Free Breakfast'),
                  DetailCategoryChip(
                      icon: 'assets/icons/Icon.svg',
                      label: '5.0')
                ]
            ),
            SizedBox(height: 16.h),
            DetailHotelInfo(
                title: 'The Aston Vill Hotel',
                price: 200.7,
                location: 'Alice Springs NT 0870, Australia'),
            SizedBox(height: 16.h),
            Text(
                'Description',
                style: AppTextStyles.subtitle),
            SizedBox(height: 8.h),
            Description(),
            SizedBox(height: 16.h),
            Text(
                'Preview',
                style: AppTextStyles.subtitle),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ImagePreviewCard(image: 'assets/images/imagePreview.png'),
                ImagePreviewCard(image: 'assets/images/imagePreview1.png'),
                ImagePreviewCard(image: 'assets/images/imagePreview2.png'),
              ],
            ),
            SizedBox(height: 16.h),
            BookingBotton(),
            SizedBox(height: 50.h),
          ],
        ),
      ),
    );
  }
}