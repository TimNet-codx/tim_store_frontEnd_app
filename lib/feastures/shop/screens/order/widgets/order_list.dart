import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tim_store/common/widgets/custom_shape/container/rounded_container.dart';
import 'package:tim_store/utils/constants/colors.dart';
import 'package:tim_store/utils/constants/sizes.dart';
import 'package:tim_store/utils/helpers/helper_functions.dart';

class TOrderListItems extends StatelessWidget {
  const TOrderListItems({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return ListView.separated(
      shrinkWrap: true,
      itemCount: 10,
      separatorBuilder: (_, __) => const SizedBox(height: TSizes.spaceBtwItems,),
      itemBuilder: (_, index) =>  TRoundedContainer(
        showBorder: true,
        backgroundColor: dark ? TColors.dark : TColors.light,
        padding: const EdgeInsets.all(TSizes.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Iconsax.ship),
                SizedBox(width: TSizes.spaceBtwItems / 2,),
      
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                     Text('Processing', style: Theme.of(context).textTheme.bodyLarge!.apply(color: TColors.primary, fontWeightDelta: 1),),
                     Text('07 June 2025', style: Theme.of(context).textTheme.headlineSmall,),
                    ],
                  ),
                ),
                IconButton(onPressed: () {}, icon: const Icon(Iconsax.arrow_right_34, size: TSizes.iconSm))
              ],),
      
             const SizedBox(height: TSizes.spaceBtwItems,),
      
              Row(
                children: [
                  Expanded(
                    child: Row(
                    children: [
                      Icon(Iconsax.tag),
                      SizedBox(width: TSizes.spaceBtwItems / 2,),        
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                           Text('Order', style: Theme.of(context).textTheme.labelMedium,),
                           Text('[#67878]', style: Theme.of(context).textTheme.titleMedium,),
                          ],
                        ),
                      ),
                      
                    ],),
                  ),
      
      
                  Expanded(
                    child: Row(
                    children: [
                      Icon(Iconsax.calendar),
                      SizedBox(width: TSizes.spaceBtwItems / 2,),
                    
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                           Text('Shipping Date', style: Theme.of(context).textTheme.labelMedium),
                           Text('07 June 2025', style: Theme.of(context).textTheme.titleMedium,),
                          ],
                        ),
                      ),
                      
                    ],),
                  ),
                ],
              )
          ],
          ),
      ),
    );
  }
}