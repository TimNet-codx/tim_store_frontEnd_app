import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tim_store/common/widgets/appbar/appbar.dart';
import 'package:tim_store/common/widgets/appbar/tabbar.dart';
import 'package:tim_store/common/widgets/brands/brand_card.dart';
import 'package:tim_store/common/widgets/custom_shape/container/search_container.dart';
import 'package:tim_store/common/widgets/layouts/grid_layout.dart';
import 'package:tim_store/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:tim_store/common/widgets/texts/section_heading.dart';
import 'package:tim_store/feastures/shop/screens/brand/all_brands.dart';
import 'package:tim_store/feastures/shop/screens/store/widgets/category_tab.dart';
import 'package:tim_store/utils/constants/colors.dart';
import 'package:tim_store/utils/constants/sizes.dart';
import 'package:tim_store/utils/helpers/helper_functions.dart';

class Store extends StatelessWidget {
  const Store({super.key});

  @override
  Widget build(BuildContext context) {
 final dark = THelperFunctions.isDarkMode(context);
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: TAppBar(
          title: Text('Store'),
          actions: [
            TCartCounterIcon(onPressed: () {}, iconColor: dark ? TColors.light : TColors.dark,)
          ],
        ),
        body: NestedScrollView(headerSliverBuilder: (_, innerBoxIsScrolled){
          return [
            SliverAppBar(
              automaticallyImplyLeading: false,
              pinned: true,
              floating: true,
              backgroundColor: dark ? TColors.black : TColors.white,
              expandedHeight: 440,
      
              flexibleSpace: Padding(
                padding: EdgeInsets.all(TSizes.defaultSpace),
                child: ListView(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    // Search Bar
                    const SizedBox(height: TSizes.spaceBtwItems,),
                    TSearchContainer(text: "Search in Store", showBorder: true, showBackground: false, padding: EdgeInsets.zero),
                    const SizedBox(height: TSizes.spaceBtwSections,),
                    // Featured Brands
                    TSectionHeading(title: 'Featured Brands', onPerssed: () => Get.to(() => const AllBrandsScreen()),),
                    const SizedBox(height: TSizes.spaceBtwItems / 1.0,),
      
                    TGridLayout(itemCount: 4, mainAxisExtent: 80, itemBuilder: (_, index){
                    return const  TBrandCard();
                   })  
                  ],  
                ),
                ),
                
                // Tab
                bottom: const TTabBar(
                   tabs: [
                    Tab(child: Text('Sports')),
                    Tab(child: Text('Furniture')),
                    Tab(child: Text('Electronics')),
                    Tab(child: Text('Cloths')),
                    Tab(child: Text('Cosmetics')),
                  ]
                ),
            )
          ];
        }, body: TabBarView(
          children: [
             TCategoryTab(),
             TCategoryTab(),
             TCategoryTab(),
             TCategoryTab(),
             TCategoryTab(),

          ],
        )),
      ),
    );
  }
}

