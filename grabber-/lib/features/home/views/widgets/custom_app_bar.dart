import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:grabber/core/consts/app_assets.dart';
import 'package:grabber/core/consts/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onActionTap;
  final String? actionIcon;

  const CustomAppBar({
    super.key,
    required this.title,
    this.onActionTap,
    this.actionIcon,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,

      leading: const SizedBox.shrink(),
      scrolledUnderElevation: 0,
      surfaceTintColor: AppColors.transparent,
      leadingWidth: 0,
      title: Row(
        children: [
          Image.asset(AppIcons.motors, width: 24.w, height: 24.w),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: Colors.black,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Image.asset(AppIcons.bottomArrow, width: 24.w, height: 22.h),
          const Spacer(),
          if (actionIcon != null)
            InkWell(
              onTap: onActionTap,
              borderRadius: BorderRadius.circular(50.r),
              child: Padding(
                padding: EdgeInsets.all(6.w),
                child: Image.asset(actionIcon!, width: 24.w, height: 24.w),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight.h);
}
