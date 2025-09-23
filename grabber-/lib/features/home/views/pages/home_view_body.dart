import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:grabber/core/consts/app_assets.dart';
import 'package:grabber/core/consts/app_colors.dart';
import 'package:grabber/core/router/route_names.dart';
import 'package:grabber/features/home/data/datasources/RemoteDataSource.dart';
import 'package:grabber/features/home/data/models/home_model.dart';
import 'package:grabber/features/home/views/widgets/add_to_basct_conteair.dart';
import 'package:grabber/features/home/views/widgets/banner_view.dart';
import 'package:grabber/features/home/views/widgets/categories_view.dart';
import 'package:grabber/features/home/views/widgets/custom_app_bar.dart';
import 'package:grabber/features/home/views/widgets/fruits_see_all_line.dart';
import 'package:grabber/features/home/views/widgets/proudects_card_list_view.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  List<Fruits> basketList = [];
  List<int> itemCounts = [];
  bool isSelected(Fruits fruit) => basketList.contains(fruit);
  void toggleState(Fruits fruit) {
    setState(() {
      if (basketList.contains(fruit)) {
        int index = basketList.indexOf(fruit);
        basketList.remove(fruit);
        itemCounts.removeAt(index);
      } else {
        basketList.add(fruit);
        itemCounts.add(1);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              CustomAppBar(
                title: "61 Hopper street..",
                actionIcon: AppIcons.vector1,
                onActionTap: () {
                  GoRouter.of(context).push(
                    RouteNames.cart,
                    extra: {'basketList': basketList, 'itemCounts': itemCounts},
                  );
                },
              ),
              SizedBox(height: 20.h),
              BannersView(),
              SizedBox(height: 20.h),
              CategoriesView(),
              SizedBox(height: 10.h),
              FruitsAndSeeAllLine(),
              SizedBox(height: 10.h),
              ProductsCardListView(
                toggleState: toggleState,
                isSelected: isSelected,
                fruits: fruits,
              ),
              SizedBox(height: 10.h),
              ViewAddToBasct(
                basketList: basketList,
                itemCounts: itemCounts,
                itemCount: itemCounts.length,
                updateItemCount: (index, newCount) {
                  setState(() {
                    itemCounts[index] = newCount;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
