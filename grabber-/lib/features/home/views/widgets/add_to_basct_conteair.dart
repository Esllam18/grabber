import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/core/consts/app_assets.dart';
import 'package:grabber/core/consts/app_colors.dart';
import 'package:grabber/core/widgets/custom_text.dart';
import 'package:grabber/features/home/data/models/home_model.dart';
import 'package:grabber/features/home/views/widgets/widget_botton.dart';

class ViewAddToBasct extends StatefulWidget {
  const ViewAddToBasct({
    super.key,
    required this.basketList,
    required this.itemCounts,
    required this.itemCount,
    required void Function(int index, int newCount) updateItemCount,
  });

  final List<Fruits> basketList;
  final List<int> itemCounts;
  final int itemCount;

  @override
  State<ViewAddToBasct> createState() => _ViewAddToBasctState();
}

class _ViewAddToBasctState extends State<ViewAddToBasct> {
  void updateItemCount(int index, int newCount) {
    setState(() {
      if (newCount > 0) {
        widget.itemCounts[index] = newCount;
      } else {
        widget.basketList.removeAt(index);
        widget.itemCounts.removeAt(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70.h,
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7.r),
        color: AppColors.primary,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: widget.basketList.length,
              shrinkWrap: true,

              itemBuilder: (context, index) {
                return CircleAvatar(
                  child: CircleAvatar(
                    radius: 48.r,
                    backgroundColor: const Color(0xffF6F6F6),
                    child: Image.asset(
                      widget.basketList[index].image,
                      width: 30.w,
                      height: 24.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ),

          SizedBox(width: 10.w),

          // Divider
          VerticalDivider(
            width: 1.w,
            color: Colors.white,
            thickness: 1,
            indent: 10.h,
            endIndent: 10.h,
          ),

          SizedBox(width: 10.w),

          // زرار عرض السلة
          GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20.r),
                  ),
                ),
                isScrollControlled: true,
                builder: (context) {
                  return BasketBottomSheet(
                    basketList: widget.basketList,
                    itemCounts: widget.itemCounts,
                    updateItemCount: updateItemCount,
                  );
                },
              );
            },
            child: CustomText(
              txt: 'View Basket',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),

          SizedBox(width: 10.w),

          Padding(
            padding: EdgeInsets.only(right: 10.w),
            child: Badge(
              label: Text(
                widget.basketList.length.toString(),
                style: TextStyle(fontSize: 12.sp),
              ),
              child: Image.asset(AppIcons.vector, width: 24.w, height: 24.h),
            ),
          ),
        ],
      ),
    );
  }
}
