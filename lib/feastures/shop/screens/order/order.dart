import 'package:flutter/material.dart';
import 'package:tim_store/common/widgets/appbar/appbar.dart';
import 'package:tim_store/feastures/shop/screens/order/widgets/order_list.dart';
import 'package:tim_store/utils/constants/sizes.dart';

class OrderScrern extends StatelessWidget {
  const OrderScrern({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(title: Text('My Orders', style: Theme.of(context).textTheme.headlineSmall), showBackArrow: true,),
      body: Padding(
        padding: EdgeInsets.all(TSizes.defaultSpace),

        child: TOrderListItems(),
      ),
    );
  }
}