import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task7/core/app_text_styles/app_text_styles.dart';
import 'package:task7/features/hotel/presentation/pages/hotel_detail_page.dart';
import 'package:task7/features/hotel/presentation/widgets/widget_hotel/category_chip.dart';
import 'package:task7/features/hotel/presentation/widgets/widget_hotel/hotel_card.dart';
import 'package:task7/features/hotel/presentation/widgets/widget_hotel/hotel_header.dart';
import '../../../../core/app_colors/app_colors.dart';
import '../widgets/widget_hotel/popular_hotel_card.dart';

class HotelPage extends StatefulWidget {
  const HotelPage({super.key});

  @override
  State<HotelPage> createState() => HotelPageState();
}

class HotelPageState extends State<HotelPage> {
  String selectedLabel = 'Home';
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Padding(
          padding: EdgeInsets.only(left: 24.w,right: 24.w,top: 68.h),
          child: Column(
              children: [
                HotelHeader(),
                SizedBox(height: 24.h),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CategoryChip(
                        selected: selectedLabel == 'Home',
                        onTap: () {
                          setState(() {
                            selectedLabel='Home';});
                          },
                        icon: "assets/icons/house-2.svg",
                        label: 'Home',),
                      CategoryChip(
                        selected: selectedLabel == 'HomeStay',
                        onTap: () {
                          setState(() {
                            selectedLabel='HomeStay';});
                          },
                        icon: "assets/icons/building-3.svg",
                        label: 'HomeStay',),
                      CategoryChip(
                        selected: selectedLabel == 'Apart',
                        onTap: () {
                          setState(() {
                            selectedLabel='Apart';});
                          },
                        icon: "assets/icons/buildings.svg",
                        label: 'Apart',),
                    ]
                ),
                SizedBox(height: 24.h),
                Row(
                  children: [
                    Text(
                        'Near Location',
                        style: AppTextStyles.title),
                    const Spacer(),
                    Text(
                        'See all',
                        style: AppTextStyles.seeAll),
                    SizedBox(width: 24.w),
                  ],
                ),
                SizedBox(height: 16.h),
                SizedBox(
                  height: 286.h,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      HotelCard(
                        image: 'assets/images/image.png',
                        name: 'The Aston Vill Hotel',
                        location: 'Alice Springs NT 0870, Australia',
                        rating: 5.0,
                        price: 200.7,
                        isFavorite: isFavorite,
                        onFavoriteTap: (){
                          setState(() {
                            isFavorite = !isFavorite;
                          });
                          },
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => HotelDetailPage()));
                          },
                      ),
                      HotelCard(
                        image: 'assets/images/image1.png',
                        name: 'Golden Palace Hotel',
                        location: 'Northern Territory, Australia',
                        rating: 4.8,
                        price: 175.9,
                        isFavorite: isFavorite,
                        onFavoriteTap: () {
                          setState(() {
                            isFavorite = !isFavorite;});
                          },
                        onTap: (){
                          Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => HotelDetailPage()));
                          },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24.h),
                Row(
                    children: [
                      Text(
                          'Popular Hotel',
                          style: AppTextStyles.title),
                      const Spacer(),
                      Text(
                          'See all',
                          style: AppTextStyles.seeAll),
                      SizedBox(width: 24.w),
                    ]
                ),
                SizedBox(height: 10.h),
                PopularHotelCard(
                  image: 'assets/images/image2.png',
                  name: 'Asteria Hotel',
                  location: 'Wilora NT 0872, Australia',
                  rating: 5.0,
                  price: 165.3,
                ),
              ]
          )
      )
    );
  }
}