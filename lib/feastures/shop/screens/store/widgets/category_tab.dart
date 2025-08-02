import 'package:flutter/material.dart';
import 'package:tim_store/common/widgets/brands/brand_show_case.dart';
import 'package:tim_store/common/widgets/layouts/grid_layout.dart';
import 'package:tim_store/common/widgets/products/product_card/product_card_vertical.dart';
import 'package:tim_store/common/widgets/texts/section_heading.dart';
import 'package:tim_store/utils/constants/image_strings.dart';
import 'package:tim_store/utils/constants/sizes.dart';

class TCategoryTab extends StatelessWidget {
  const TCategoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return   ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: [
          Padding(
                padding: const EdgeInsets.all(TSizes.defaultSpace),
                child: Column(
                  children: [
                    // Brands
                    TBrandShowcase(images: [TImages.productImage1, TImages.productImage2, TImages.productImage3],),
                    const SizedBox(height: TSizes.spaceBtwItems,),
                    // Products
                    TSectionHeading(title: 'You might like', onPerssed: () {},),
                    const SizedBox(height: TSizes.spaceBtwItems,),
      
                    TGridLayout(itemCount: 4, itemBuilder: (_, index) => TProductCardVertical()),
                    const SizedBox(height: TSizes.spaceBtwSections,),

                  ],
                ),
      ),
      ],
      
    
    );
  }
}