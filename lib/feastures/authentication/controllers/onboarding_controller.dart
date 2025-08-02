import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tim_store/feastures/authentication/screens/login/login.dart';

class OnboardingController extends GetxController{
   static OnboardingController get instance => Get.find();

   // Variable
   final pageController = PageController();
   Rx<int> currentPageIndex = 0.obs; 

   // Upadte Current Index when Page Scroll
   void updatePageIndicator(index) => currentPageIndex.value = index;

   // jump to the specific dot selected page
   void dotNavigationClick(index){
    currentPageIndex.value = index;
    pageController.jumpToPage(index);
   }

   // Update Curret Index & jump to the next page
   void nextPage(){
    if(currentPageIndex.value == 2){
       Get.to(LoginScreen());
    }else{
      int page = currentPageIndex.value + 1;
      //currentPageIndex.value = page;
      pageController.jumpToPage(page);
    }
   }

    // Update Current Index & jump to the last page
    void skipPage(){
      currentPageIndex.value = 2;
    // pageController.jumpToPage(2);
    Get.to(LoginScreen());
    }
}