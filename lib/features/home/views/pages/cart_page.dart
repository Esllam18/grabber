import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/core/consts/app_assets.dart';
import 'package:grabber/core/consts/app_colors.dart';
import 'package:grabber/core/widgets/custom_text.dart';
import 'package:grabber/features/home/data/models/home_model.dart';
import 'package:grabber/features/home/views/widgets/total_prise.dart';
import 'package:grabber/features/home/views/widgets/widget_botton.dart';

class CartPage extends StatefulWidget {
  final List<Fruits> basketList;
  final List<int> itemCounts;

  const CartPage({
    super.key,
    required this.basketList,
    required this.itemCounts,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  void updateItemCount(int index, int newCount) {
    setState(() {
      if (newCount > 0) {
        widget.itemCounts[index] = newCount.clamp(1, 999);
      } else {
        widget.basketList.removeAt(index);
        widget.itemCounts.removeAt(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(child: _buildBasketContent()),
            ),
            _buildTotalPrice(),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: AppColors.white,
      centerTitle: true,
      leading: IconButton(
        icon: Icon(Icons.arrow_back, color: Colors.black, size: 22.sp),
        onPressed: () => Navigator.pop(context),
        tooltip: 'Go back',
      ),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: CustomText(
              txt: 'Cart',
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(width: 8.w),
          if (widget.basketList.isNotEmpty)
            CircleAvatar(
              radius: 10.r,
              backgroundColor: AppColors.grey,
              child: CustomText(
                txt: widget.basketList.length.toString(),
                fontSize: 12.sp,
                color: Colors.white,
              ),
            ),
        ],
      ),
      actions: [
        TextButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: CustomText(txt: 'Navigating to Orders')),
            );
          },
          icon: Image.asset(
            AppIcons.ordersIcon,
            width: 16.w,
            height: 18.h,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.error, size: 16.sp),
          ),
          label: CustomText(
            txt: 'Orders',
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
          style: TextButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
          ),
        ),
      ],
    );
  }

  Widget _buildBasketContent() {
    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      child: BasketBottomSheet(
        basketList: widget.basketList,
        itemCounts: widget.itemCounts,
        updateItemCount: updateItemCount,
      ),
    );
  }

  Widget _buildTotalPrice() {
    return Padding(
      padding: EdgeInsets.all(15.w),
      child: TotalPriceWidget(
        basketList: widget.basketList,
        itemCounts: widget.itemCounts,
      ),
    );
  }
}
