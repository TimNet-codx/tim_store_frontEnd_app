import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tim_store/feastures/authentication/screens/password_configuration/forgot_password.dart';
import 'package:tim_store/feastures/authentication/screens/signup/signup.dart';
import 'package:tim_store/navigation_menu.dart';
import 'package:tim_store/utils/constants/sizes.dart';
import 'package:tim_store/utils/constants/text_strings.dart';

class TLoginForm extends StatelessWidget {
  const TLoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: TSizes.spaceBtwSections),
        child: Column(
          children: [
            // Email TextField
          //    Container(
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
                    decoration: const InputDecoration(prefixIcon: Icon(Iconsax.direct_right,), labelText: TTexts.email),
                  ),
         
          const SizedBox(height: TSizes.spaceBtwInputFields,),
          // password TextField
          // Container(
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
          //   child: TextFormField(
          //     decoration: const InputDecoration(
          //       prefixIcon: Icon(Iconsax.password_check,),
          //       labelText: TTexts.password,
          //       suffixIcon: Icon(Iconsax.eye_slash),
          //     ),
          //   ),
          // ),
           TextFormField(
                    decoration: const InputDecoration(prefixIcon: Icon(Iconsax.password_check,),labelText: TTexts.password, suffixIcon: Icon(Iconsax.eye_slash)),
                  ),
          const SizedBox(height: TSizes.spaceBtwInputFields / 2),
        
          // Remember Me & Forgot Password
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Remember Me
              Row(children: [
                Checkbox(value: true, onChanged: (value) {}),
                const Text(TTexts.rememberMe)       
              ],),
              // Forgot Password
              TextButton(onPressed: () => Get.to(() => const ForgotPassword()), child: const Text(TTexts.forgetPassword)),
            ],),
            const SizedBox(height: TSizes.spaceBtwSections,),
        
            // Sign In Button
            SizedBox(
              width: double.infinity, 
              height: 50,
            //  child: ElevatedButton( child: const Text(TTexts.signIn),),
                child: ElevatedButton(
                  onPressed: () => Get.to(() => const NavigationMenu()),
                  style: ElevatedButton.styleFrom(
                          // backgroundColor: const Color(0xFFFF9900),
                          // backgroundColor:  TColors.buttonPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(TSizes.borderRadiusLg),
                          ),
                        ),
                  child: const Text(TTexts.signIn),
             ),
            ),
            const SizedBox(height: TSizes.spaceBtwItems,),
            // Create Account Button
            SizedBox(
              width: double.infinity, 
              height: 50,
           // child: OutlinedButton(onPressed: () => Get.to(() => const SignupScreen()), child: const Text(TTexts.createAccount),),
             child: OutlinedButton(
                 onPressed: () => Get.to(() => const SignupScreen()),
                  style: OutlinedButton.styleFrom(
                          // backgroundColor: const Color(0xFFFF9900),
                          // backgroundColor:  TColors.buttonPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(TSizes.borderRadiusLg),
                          ),
                        ),
                  child: const Text(TTexts.createAccount),
             ),
            ),
            
          ],
        ),
      )
      );
  }
}
