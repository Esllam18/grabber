import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/core/utils/responsive_helper.dart';
import 'package:grabber/features/home/data/datasources/RemoteDataSource.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: List.generate(categories.length, (index) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Column(
              children: [
                CircleAvatar(
                  radius: responsive.setWidth(30),
                  backgroundColor: const Color(0xffF6F6F6),
                  child: Image.asset(
                    categories[index].image,
                    width: responsive.setWidth(45.19),
                    height: responsive.setHeight(50),
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: 12.h),
                Text(
                  categories[index].name,
                  style: TextStyle(
                    color: const Color(0xff5A5555),
                    fontSize: responsive.setFont(12).sp,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
