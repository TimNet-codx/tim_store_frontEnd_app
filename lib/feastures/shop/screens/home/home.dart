import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tim_store/common/widgets/custom_shape/container/primary_header_container.dart';
import 'package:tim_store/common/widgets/custom_shape/container/search_container.dart';
import 'package:tim_store/common/widgets/layouts/grid_layout.dart';
import 'package:tim_store/common/widgets/products/product_card/product_card_vertical.dart';
import 'package:tim_store/common/widgets/texts/section_heading.dart';
import 'package:tim_store/feastures/shop/screens/all_products/all_products.dart';
import 'package:tim_store/feastures/shop/screens/home/widgets/home_appbar.dart';
import 'package:tim_store/feastures/shop/screens/home/widgets/home_categories.dart';
import 'package:tim_store/feastures/shop/screens/home/widgets/promo_slider.dart';
import 'package:tim_store/utils/constants/image_strings.dart';
import 'package:tim_store/utils/constants/sizes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            TPrimaryHeaderContainer(
              child: Column(
                children: [
                  // Appbar
                  THomeAppBar(),
                  SizedBox(height: TSizes.spaceBtwSections),
                  // Searchbar
                  TSearchContainer(text: 'Search in Store'),
                  SizedBox(height: TSizes.spaceBtwSections),
                  // Categories
                 Padding(
                  padding: const EdgeInsets.only(left: TSizes.defaultSpace),
                  child: Column(
                    children: [
                      // Categories Header
                      TSectionHeading(title: 'Popular Categories', onPerssed: () {},),
                      SizedBox(height: TSizes.spaceBtwItems,),
                     // Categories List
                     THomeCategories(),
                    ],
                  ),
                  ),
                  const SizedBox(height: TSizes.spaceBtwSections,)


                ],
              )
            ),
            Padding(
              padding: const EdgeInsets.all(TSizes.defaultSpace),
              child: Column(
                children: [
                  // Promo Slider
                  TPromoSlider(banners: [TImages.promoBanner1, TImages.promoBanner2, TImages.promoBanner3],),
                  const SizedBox(height: TSizes.spaceBtwSections,),

                  // Heading
                  TSectionHeading(title: 'Popular Products', onPerssed: () => Get.to(() => const AllProducts()),),
                  const SizedBox(height: TSizes.spaceBtwItems,),

                  // Popular Products
                  TGridLayout(itemCount: 4, itemBuilder: (_ , index ) => const TProductCardVertical(),)
      
                ],
              ),

              )
          ],),
      ),
    );
  }
}















