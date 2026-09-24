import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';


class CarouselSliderIndicator extends StatefulWidget {
  final  List<Object> posts;
  final int currentIndex;

  const CarouselSliderIndicator({
    super.key,
    required this.posts,
    required this.currentIndex,
  });

  @override
  State<CarouselSliderIndicator> createState() => _CarouselSliderIndicatorState();
}

class _CarouselSliderIndicatorState extends State<CarouselSliderIndicator> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 10.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: widget.posts.asMap().entries.map((entry) {
            return GestureDetector(
              // onTap: () => setState(() {
              //   widget.currentIndex = entry.key;
              // }),
              child: Container(
                width: 8.0.r,
                height: 8.0.r,
                margin:   EdgeInsets.symmetric(vertical: 4.0.h, horizontal: 2.0.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:  widget.currentIndex == entry.key
                      ? AppColors.navColor2
                      : Colors.grey,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
