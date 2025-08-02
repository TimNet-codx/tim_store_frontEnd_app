import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tim_store/feastures/authentication/screens/signup/widgets/terms_conditions_checkbox.dart';
import 'package:tim_store/feastures/authentication/screens/signup/verify_email.dart';
import 'package:tim_store/utils/constants/sizes.dart';
import 'package:tim_store/utils/constants/text_strings.dart';

class TSignUpForm extends StatelessWidget {
  const TSignUpForm({super.key});
  @override
  Widget build(BuildContext context) {
  // final dark = THelperFunctions.isDarkMode(context);

    return Form(
      child: Column(
        children: [
          // First Name $ Last Name  
         Row(
          children: [
                  Expanded(child:  TextFormField(
                decoration: const InputDecoration(prefixIcon: Icon(Iconsax.user), labelText: TTexts.firstName),
              ),),
              const SizedBox(width: TSizes.spaceBtwInputFields,),
                Expanded(child:  TextFormField(
                decoration: const InputDecoration( prefixIcon: Icon(Iconsax.user), labelText: TTexts.lastName,),
              ),),
                ],
              ),
            const SizedBox(height: TSizes.spaceBtwInputFields,),
          // Username  
         TextFormField(
         decoration: const InputDecoration(prefixIcon: Icon(Iconsax.user_edit), labelText: TTexts.username,),
            ),  
         const SizedBox(height: TSizes.spaceBtwInputFields,),
          // Email  
         TextFormField(
         decoration: const InputDecoration(prefixIcon: Icon(Iconsax.direct), labelText: TTexts.email,),
            ), 
         const SizedBox(height: TSizes.spaceBtwInputFields,),
          // Phone Number   
         TextFormField(
         decoration: const InputDecoration(prefixIcon: Icon(Iconsax.call), labelText: TTexts.phoneNo,),
            ),
         const SizedBox(height: TSizes.spaceBtwInputFields,),
          // Password
         TextFormField(
         decoration: const InputDecoration(labelText: TTexts.password,
                    prefixIcon: Icon(Iconsax.password_check),
                    suffixIcon:  Icon(Iconsax.eye_slash)),
            ),
         const SizedBox(height: TSizes.spaceBtwInputFields,),
          // Confirm Password
         TextFormField(
         decoration: const InputDecoration( labelText: TTexts.confirmPassword,
                    prefixIcon: Icon(Iconsax.password_check),
                    suffixIcon:  Icon(Iconsax.eye_slash)),
            ),

          // Terms & conditions
          const  TTermsAndConditionChckbox(),
          const SizedBox(height: TSizes.spaceBtwSections,),
            // Signup Button & Create Account Button
          //SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => Get.to(() => const SignupScreen()), child: const Text(TTexts.createAccount),),), 
          SizedBox(
          width: double.infinity,
          height: 50,
          //child: ElevatedButton( child: const Text(TTexts.signIn),),
          child: ElevatedButton(
            onPressed: () => Get.to(() => const VerifyEmailSreen()), 
              style: ElevatedButton.styleFrom(
                      // backgroundColor:  TColors.buttonPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(TSizes.borderRadiusLg),
                      ),
                    ),
              child: const Text(TTexts.createAccount),
        ),
        ),       
        ],
      )
      );
  }
}

