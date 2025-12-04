import 'package:flutter/material.dart';
import 'package:news_app/core/theme/app_assets.dart';

import '../home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/splash';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 3)).then((_){
      Navigator.pushReplacementNamed(context, HomeScreen.routeName);

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(AppAssets.logo),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row( mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppAssets.branding, width: MediaQuery.sizeOf(context).width * .6,),
          ],
        ),
      ),

    );
  }
}
