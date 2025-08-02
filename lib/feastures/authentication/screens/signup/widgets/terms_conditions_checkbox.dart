import 'package:flutter/material.dart';
import 'package:tim_store/utils/constants/colors.dart';
import 'package:tim_store/utils/constants/text_strings.dart';
import 'package:tim_store/utils/helpers/helper_functions.dart';

class TTermsAndConditionChckbox extends StatelessWidget {
  const TTermsAndConditionChckbox({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Row(children: [
      SizedBox(child: Checkbox(value: true, onChanged: (value){})),
      const SizedBox(width: 1,),
      Text.rich(
        TextSpan(children:[
          TextSpan(text: '${TTexts.iAgreeTo} ', style: Theme.of(context).textTheme.bodySmall),
          TextSpan(text: '${TTexts.privacyPolicy} ', style: Theme.of(context).textTheme.bodyMedium!.apply(
            color: dark ? Colors.white : TColors.primary,
            decoration: TextDecoration.underline,
          ) ),
          TextSpan(text: '${TTexts.and} ', style: Theme.of(context).textTheme.bodySmall),
           TextSpan(text: TTexts.termsOfUse, style: Theme.of(context).textTheme.bodyMedium!.apply(
            color: dark ? Colors.white : TColors.primary,
            decoration: TextDecoration.underline,
          ) ),
        ] )
      )
    ],);
  }
}