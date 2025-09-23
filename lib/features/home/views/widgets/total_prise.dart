import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/core/consts/app_colors.dart';
import 'package:grabber/features/home/data/models/home_model.dart';

class TotalPriceWidget extends StatefulWidget {
  final List<Fruits> basketList;
  final List<int> itemCounts;

  const TotalPriceWidget({
    super.key,
    required this.basketList,
    required this.itemCounts,
  });

  @override
  State<TotalPriceWidget> createState() => _TotalPriceWidgetState();
}

class _TotalPriceWidgetState extends State<TotalPriceWidget> {
  double calculateTotalPrice() {
    double totalPrice = 0.0;
    for (
      int i = 0;
      i < widget.basketList.length && i < widget.itemCounts.length;
      i++
    ) {
      String cleanedPrice = widget.basketList[i].price.replaceAll(
        RegExp(r'[^\d.]'),
        '',
      );
      double? price = double.tryParse(cleanedPrice);
      if (price != null) {
        totalPrice += price * widget.itemCounts[i];
      } else {
        debugPrint(
          'Error: Invalid price format for ${widget.basketList[i].name}: ${widget.basketList[i].price}',
        );
      }
    }
    return totalPrice;
  }

  @override
  Widget build(BuildContext context) {
    double totalPrice = calculateTotalPrice();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: [
              BoxShadow(
                color: const Color(0xffF6F6F6),
                spreadRadius: 1.r,
                blurRadius: 5.r,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Text(
              widget.basketList.isEmpty
                  ? 'Total Price: \$0.00'
                  : 'Total Price: \$${totalPrice.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        SizedBox(height: 8.h),
        widget.basketList.isNotEmpty
            ? GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/checkout');
                },
                child: Container(
                  height: 50.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Center(
                    child: Text(
                      'Go to Checkout',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              )
            : SizedBox.shrink(),
      ],
    );
  }
}
