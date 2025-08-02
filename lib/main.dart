import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tim_store/app.dart';
import 'package:tim_store/firebase_options.dart';
 main()  {
  //Add Widgets Binding
  //final WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

 
  //Todo: Init Local Stroge
 //await GetStorage.init();
  //Todo: Await Native Splash
 //FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  //Todo: Initialize Firebase

  //Initialize Authentication 
  //await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // .then(
  //     (FirebaseApp value) => Get.put(AuthenticationRepository()),
  // );

  runApp(const App());
}

