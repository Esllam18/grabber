import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/core/consts/app_assets.dart';
import 'package:grabber/core/consts/app_colors.dart';
import 'package:grabber/core/widgets/custom_text.dart';
import 'package:grabber/features/home/data/models/home_model.dart';

class ProductsCardListView extends StatelessWidget {
  const ProductsCardListView({
    super.key,
    required this.fruits,
    required this.toggleState,
    required this.isSelected,
  });

  final List<Fruits> fruits;
  final Function(Fruits) toggleState;
  final Function(Fruits) isSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          fruits.length,
          (index) => _buildProductCard(context, index),
        ),
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, int index) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardImage(index),
          SizedBox(height: 20.h),
          CustomText(
            txt: fruits[index].name,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
          SizedBox(height: 10.h),
          _buildRatingRow(index),
          SizedBox(height: 10.h),
          CustomText(
            txt: fruits[index].price,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ],
      ),
    );
  }

  Widget _buildCardImage(int index) {
    return Stack(
      children: [
        Container(
          height: 147.h,
          width: 160.w,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadowLight,
                spreadRadius: 1,
                blurRadius: 5,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Image.asset(
              fruits[index].image,
              height: 130.h,
              width: 105.w,
              fit: BoxFit.contain,
            ),
          ),
        ),
        Positioned(
          bottom: 5.h,
          right: 5.w,
          child: GestureDetector(
            onTap: () => toggleState(fruits[index]),
            child: CircleAvatar(
              radius: 20.r,
              backgroundColor: AppColors.accent,
              child: Image.asset(
                isSelected(fruits[index]) ? AppIcons.trash : AppIcons.add,
                width: 18.w,
                height: 18.h,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRatingRow(int index) {
    return Row(
      children: [
        Icon(Icons.star, size: 16.sp, color: const Color(0xffFFD500)),
        SizedBox(width: 5.w),
        CustomText(
          txt: '${fruits[index].rating}  ${fruits[index].retingCount}',
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ],
    );
  }
}
