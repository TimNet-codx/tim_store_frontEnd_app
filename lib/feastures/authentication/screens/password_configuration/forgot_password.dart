import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tim_store/common/widgets/appbar/appbar.dart';
import 'package:tim_store/feastures/authentication/screens/password_configuration/reset_password.dart';
import 'package:tim_store/utils/constants/sizes.dart';
import 'package:tim_store/utils/constants/text_strings.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(
         showBackArrow: true,
      ),
      body:  Padding(
        padding: EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Headings
            Text(TTexts.forgetPasswordTitle, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: TSizes.spaceBtwItems,),
            Text(TTexts.forgetPasswordSubTitle, style: Theme.of(context).textTheme.labelMedium),
            const SizedBox(height: TSizes.spaceBtwSections * 2),
            //Text Field
          //   Container(
          //    decoration: BoxDecoration(
          //       color: Colors.white,
          //       borderRadius: BorderRadius.circular(TSizes.borderRadiusLg),
          //       boxShadow: [
          //         BoxShadow(
          //           color: Colors.black.withOpacity(0.1),
          //           blurRadius: 10,
          //           offset: const Offset(0, 4),
          //         ),
          //       ],
          //     ),
          //   child:  TextFormField(
          //   decoration: const InputDecoration(
          //     prefixIcon: Icon(Iconsax.direct_right,),
          //     labelText: TTexts.email
          //   ),
          // ),
          // ),
           TextFormField(
                    decoration: const InputDecoration( prefixIcon: Icon(Iconsax.direct_right,),labelText: TTexts.email),
                  ),
          const SizedBox(height: TSizes.spaceBtwSections,),
            // Submit Button
          SizedBox(
              width: double.infinity,
              height: 50,
                child: ElevatedButton(
                  onPressed: () => Get.off(() => const ResetPassword()),
                  style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(TSizes.borderRadiusLg),
                          ),
                        ),
                  child: const Text(TTexts.tContinue),
             ),
            ),
          ],
        ),
        )
    );
  }
}