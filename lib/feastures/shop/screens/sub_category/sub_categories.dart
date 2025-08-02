import 'package:flutter/material.dart';
import 'package:tim_store/common/widgets/appbar/appbar.dart';
import 'package:tim_store/common/widgets/images/t_rounded_image.dart';
import 'package:tim_store/common/widgets/products/product_card/product_card_horizontal.dart';
import 'package:tim_store/common/widgets/texts/section_heading.dart';
import 'package:tim_store/utils/constants/image_strings.dart';
import 'package:tim_store/utils/constants/sizes.dart';

class SubCategoriesScreen extends StatelessWidget {
  const SubCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(title: Text('Sports'), showBackArrow: true,),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              // Banner 
              TRoundedImage(width: double.infinity, imageUrl:TImages.promoBanner3, applyImageRadius: true),
              const SizedBox(height: TSizes.spaceBtwSections),

              //Sub-Categories
              Column(
                children: [
                  TSectionHeading(title: 'Sports shirts', onPerssed: (){}, ),
                  const SizedBox(height: TSizes.spaceBtwItems / 2,),

                  SizedBox(
                    height: 120,
                    child: ListView.separated(
                      itemCount: 4,
                      scrollDirection: Axis.horizontal,
                      separatorBuilder: (context, index) => const SizedBox(width: TSizes.spaceBtwItems,),
                      itemBuilder: (context,  index) => const TProductCardHorizontal(),
                    ),
                  )

                ],
              )
            ],
          ),
          ),
      )
    );
  }
}