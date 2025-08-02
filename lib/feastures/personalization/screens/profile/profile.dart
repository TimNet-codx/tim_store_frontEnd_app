import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:tim_store/common/widgets/appbar/appbar.dart';
import 'package:tim_store/common/widgets/images/t_circular_image.dart';
import 'package:tim_store/common/widgets/texts/section_heading.dart';
import 'package:tim_store/feastures/personalization/screens/profile/widgets/profile_menu.dart';
import 'package:tim_store/utils/constants/image_strings.dart';
import 'package:tim_store/utils/constants/sizes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(
        showBackArrow: true,
        title: Text('Profile'),
      ),
      body: SingleChildScrollView(
       child: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          children: [
            // Profile Picture
            SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  const TCircularImage(image: TImages.user, width: 80, height: 80,),
                  TextButton(onPressed: (){}, child: const Text('Change Profile Picture'))
                ],
              ),
            ),
            // Details
            const SizedBox(height: TSizes.spaceBtwItems / 2,),
            const Divider(),
            const SizedBox(height: TSizes.spaceBtwItems,),

            // Heading Profile Info
            TSectionHeading(title: 'Profile Information', showActionButton: false,),
            const SizedBox(height: TSizes.spaceBtwItems,),

            TProfileMenu(title: 'Name', value: 'Timothy Jesulayomi', onPressed: () {},),
            TProfileMenu(title: 'Username', value: 'Tim.Net', onPressed: () {},),

            const SizedBox(height: TSizes.spaceBtwItems,),
            const Divider(),
            const SizedBox(height: TSizes.spaceBtwItems,),
            
            // Heading Personal Info
            TSectionHeading(title: 'Personal Information', showActionButton: false,),
            const SizedBox(height: TSizes.spaceBtwItems,),

            TProfileMenu(title: 'User ID', value: '221822', icon: Iconsax.copy, onPressed: () {},),
            TProfileMenu(title: 'E-mail', value: 'jesulayomitimze@gmail.com', onPressed: () {},),
            TProfileMenu(title: 'Phone Number', value: '08168172808', onPressed: () {},),
            TProfileMenu(title: 'Gender', value: 'Male', onPressed: () {},),
            TProfileMenu(title: 'Date of Birth', value: '20 June, 1998', onPressed: () {},),
            const Divider(),
            const SizedBox(height: TSizes.spaceBtwItems,),

            Center(
              child: TextButton(
                onPressed: () {},
                 child: Text('Close/Delete Account', style: TextStyle(color: Colors.red),)
                 ),
            )








          ],),
       ),
      )
      ,
    );
  }
}
