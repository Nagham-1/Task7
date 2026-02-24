import 'package:flutter/material.dart';
import '../../../../../core/app_colors/app_colors.dart';
import '../../../../../core/app_text_styles/app_text_styles.dart';

class Description extends StatelessWidget {
  const Description({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.justify,
      text: TextSpan(
        children: [
          TextSpan(
              text:
              'Aston Hotel, Alice Springs NT 0870, Australia is a modern hotel, elegant 5 star hotel overlooking the sea. perfect for a romantic, charming ',
              style: AppTextStyles.smallLabel
          ),
          TextSpan(
            text: 'Read More',
            style: AppTextStyles.smallLabel.copyWith(
              color: AppColors.blueNormal,
            ),
          ),
        ],
      ),
    );
  }
}
