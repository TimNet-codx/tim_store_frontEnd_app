import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tim_store/common/styles/spacing_styles.dart';
import 'package:tim_store/common/widgets/login_signup/form_divider.dart';
import 'package:tim_store/common/widgets/login_signup/social_buttons.dart';
import 'package:tim_store/feastures/authentication/screens/login/widgets/login_form.dart';
import 'package:tim_store/feastures/authentication/screens/login/widgets/login_header.dart';
import 'package:tim_store/utils/constants/sizes.dart';
import 'package:tim_store/utils/constants/text_strings.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    

    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingStyles.paddingWithAppBarHeight,
          child: Column(
            children: [
              //Header
              TLoginHeader(),
              // Form
              TLoginForm(),
               
               // Divider
               TFormDivider( dividerText: TTexts.orSignInWith.capitalize!,),
               const  SizedBox(height: TSizes.spaceBtwSections,),

               // Footer With Social Media Icons
               TSocialButtons()
            ],
            ),
          
        ),
      ),
    );
  }
}






