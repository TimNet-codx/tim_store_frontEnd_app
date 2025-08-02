import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tim_store/common/widgets/appbar/appbar.dart';
import 'package:tim_store/common/widgets/login_signup/form_divider.dart';
import 'package:tim_store/common/widgets/login_signup/social_buttons.dart';
import 'package:tim_store/feastures/authentication/screens/signup/widgets/signup_form.dart';
import 'package:tim_store/utils/constants/sizes.dart';
import 'package:tim_store/utils/constants/text_strings.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
       appBar: TAppBar(
        showBackArrow: true,
       ),
       body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            // Signup Title
            Text(TTexts.signupTitle, style: Theme.of(context).textTheme.headlineMedium,),
            const SizedBox(height: TSizes.spaceBtwSections,),

            // Signup Form
            const TSignUpForm(),
              const SizedBox(height: TSizes.spaceBtwSections,),
              // Divider
            TFormDivider( dividerText: TTexts.orSignUpWith.capitalize!,),
               const  SizedBox(height: TSizes.spaceBtwSections,),

               // Footer With Social Media Icons
            const TSocialButtons()
          ],)
          ),
       ) ,
    );
  }
}

