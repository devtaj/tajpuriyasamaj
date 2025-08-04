
import 'package:flutter/material.dart';
import 'package:tajpuriya_samaj/aboutMeScreen.dart';
import 'package:tajpuriya_samaj/disclaimerScreen.dart';
// import 'package:tajpuriya_samaj/device/Computer/home_screen.dart';
import 'package:tajpuriya_samaj/screens/splash_screen.dart';
import 'package:tajpuriya_samaj/termstousScreen.dart';

class AppRoutes {
  static const initial = '/devtajpuriya';
  static const home = '/home';
  static const termsOfUse = '/termsOfUse';
  static const disclaimer = '/disclaimer';
  static const aboutMeScreen = '/aboutMeScreen';
 


  static final routes = <String, WidgetBuilder>{
    initial: (_) => const SplashScreen(),
    termsOfUse: (_) => const TermsOfUseScreen(),
    disclaimer: (_) => const DisclaimerScreen(),
    aboutMeScreen: (_) => const AboutMeScreen(),

    
  };
}
