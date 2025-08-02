import 'package:flutter/material.dart';
import 'package:tim_store/common/widgets/appbar/appbar.dart';
import 'package:tim_store/common/widgets/products/sortable/sortable_product.dart';
import 'package:tim_store/utils/constants/sizes.dart';

class AllProducts extends StatelessWidget {
  const AllProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar : TAppBar(
        title: Text('Popular Products'),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: TSortableProduct(),
           ),
      ),
    );
  }
}

