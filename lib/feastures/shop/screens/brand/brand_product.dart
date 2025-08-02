import 'package:flutter/material.dart';
import 'package:tim_store/common/widgets/appbar/appbar.dart';
import 'package:tim_store/common/widgets/brands/brand_card.dart';
import 'package:tim_store/common/widgets/products/sortable/sortable_product.dart';
import 'package:tim_store/utils/constants/sizes.dart';

class BrandProduct extends StatelessWidget {
  const BrandProduct({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(title: Text('Nike'), showBackArrow: true,),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              TBrandCard(showBorder: true,),
              const SizedBox(height: TSizes.spaceBtwSections,),

              TSortableProduct(),
            ],
          ),
          
          ),
          
      ),
    );
  }
}