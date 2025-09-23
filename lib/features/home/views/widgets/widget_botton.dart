import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/core/consts/app_assets.dart';
import 'package:grabber/core/consts/app_colors.dart';
import 'package:grabber/core/widgets/custom_text.dart';
import 'package:grabber/features/home/data/models/home_model.dart';

class BasketBottomSheet extends StatefulWidget {
  const BasketBottomSheet({
    super.key,
    required this.basketList,
    required this.itemCounts,
    required this.updateItemCount,
  });

  final List<Fruits> basketList;
  final List<int> itemCounts;
  final void Function(int index, int newCount) updateItemCount;

  @override
  State<BasketBottomSheet> createState() => _BasketBottomSheetState();
}

class _BasketBottomSheetState extends State<BasketBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: widget.basketList.isEmpty
            ? _buildEmptyBasket()
            : _buildBasketList(context),
      ),
    );
  }

  Widget _buildEmptyBasket() {
    return SizedBox(
      height: 250.h,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            AppIcons.pngtreeShoppingCartIcon,
            width: 80.w,
            height: 80.h,
          ),
          SizedBox(height: 16.h),
          CustomText(
            txt: 'Your basket is empty!',
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black54,
          ),
        ],
      ),
    );
  }

  Widget _buildBasketList(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.6,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: widget.basketList.length,
        itemBuilder: (context, index) {
          if (widget.itemCounts.length <= index) {
            widget.itemCounts.add(1);
          }
          return _buildBasketItem(context, index);
        },
      ),
    );
  }

  Widget _buildBasketItem(BuildContext context, int index) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Row(
        children: [
          _buildItemImage(index),
          SizedBox(width: 15.w),
          _buildItemDetails(index),
          _buildItemControls(context, index),
        ],
      ),
    );
  }

  Widget _buildItemImage(int index) {
    return Container(
      height: 70.h,
      width: 70.w,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Image.asset(
          widget.basketList[index].image,
          height: 55.h,
          width: 55.w,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget _buildItemDetails(int index) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            txt:
                '${widget.itemCounts[index]} Bunch of ${widget.basketList[index].name}',
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: const Color(0xff0A0B0A),
          ),
          SizedBox(height: 10.h),
          CustomText(
            txt: widget.basketList[index].price,
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: const Color(0xff0A0B0A),
          ),
        ],
      ),
    );
  }

  Widget _buildItemControls(BuildContext context, int index) {
    return Container(
      height: 38.h,
      width: 90.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40.r),
        color: const Color(0xffF6F6F6),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          GestureDetector(
            onTap: () =>
                _updateCount(context, index, widget.itemCounts[index] - 1),
            child: Image.asset(
              AppIcons.trash,
              width: 18.w,
              height: 18.h,
              fit: BoxFit.cover,
            ),
          ),
          CustomText(txt: widget.itemCounts[index].toString(), fontSize: 16.sp),
          GestureDetector(
            onTap: () =>
                _updateCount(context, index, widget.itemCounts[index] + 1),
            child: Image.asset(
              AppIcons.add,
              width: 18.w,
              height: 18.h,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }

  void _updateCount(BuildContext context, int index, int newCount) {
    setState(() {
      widget.updateItemCount(index, newCount);
    });
  }
}
