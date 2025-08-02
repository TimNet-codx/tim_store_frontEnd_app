import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tim_store/common/widgets/success_screen/success_screen.dart';
import 'package:tim_store/feastures/authentication/screens/login/login.dart';
import 'package:tim_store/utils/constants/image_strings.dart';
import 'package:tim_store/utils/constants/sizes.dart';
import 'package:tim_store/utils/constants/text_strings.dart';
import 'package:tim_store/utils/helpers/helper_functions.dart';

class VerifyEmailSreen extends StatelessWidget {
  const VerifyEmailSreen ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: () => Get.offAll(() => LoginScreen()),
          icon: const Icon(CupertinoIcons.clear))
        ],
      ),
      body:  SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              // Image
              Image(
                image:  AssetImage(TImages.deliveredEmailIllustration),
                width: THelperFunctions.screenWidth() * 0.6,
                ),
                const SizedBox(height: TSizes.spaceBtwSections), 
              
              // Title &  Subtitle
              Text(TTexts.confirmEmail, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
              const SizedBox(height: TSizes.spaceBtwItems),
              Text("jesulayomitimze55@gmail.com", style: Theme.of(context).textTheme.labelLarge, textAlign: TextAlign.center,),
              const SizedBox(height: TSizes.spaceBtwItems),
              Text(TTexts.confirmEmailSubTitle, style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center,),
              const SizedBox(height: TSizes.spaceBtwSections), 

              // Buttons
            SizedBox(
              width: double.infinity,
              height: 50,
                child: ElevatedButton(
                  onPressed: () => Get.to(() => SuccessScreen(
                    image: TImages.staticSuccessIllustration,
                    title: TTexts.yourAccountCreatedTitle,
                    subTitle: TTexts.yourAccountCreatedSubTitle,
                    onPressed: () => Get.to(() => const LoginScreen())
                  )),
                  style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(TSizes.borderRadiusLg),
                          ),
                        ),
                  child: const Text(TTexts.tContinue),
             ),
            ),
            const SizedBox(height: TSizes.spaceBtwItems,),
            SizedBox(
              width: double.infinity, 
              height: 50,
             child: OutlinedButton(
                 onPressed: () {},
                  style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(TSizes.borderRadiusLg),
                          ),
                        ),
                  child: const Text(TTexts.resendEmail),
             ),
            ),
            ],
            
          ),
          ),
      )
    );
  }
}