import 'package:flutter/material.dart';
import 'package:news_app/core/theme/app_theme.dart';

import 'presentation/home/home_screen.dart';
import 'presentation/splash/splash_screen.dart';


void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      theme: AppTheme.darkTheme ,
      debugShowCheckedModeBanner: false,
routes:{
      HomeScreen.routeName :(_)=> HomeScreen() ,
      SplashScreen.routeName :(_)=> SplashScreen(),
  },
        initialRoute: SplashScreen.routeName
    );
}
}