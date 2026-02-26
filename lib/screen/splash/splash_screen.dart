import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../login/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
   
    super.initState();
     Future.delayed(const Duration(seconds: 5)).then((value) => {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const LoginScreen(),))
    });
  }
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      
      body: SingleChildScrollView(
        child: SafeArea(
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children:  [
              Padding(
                padding:  EdgeInsets.only(top: size.height*0.1),
                child: SizedBox(
                  height: size.height*0.4,
                  child: Lottie.asset(
                     'assets/lotties/circle_water_animation.json',              
                  animate: true,
                  ),
                ),
              ),
               SizedBox(
                 child: Lottie.asset(
                    'assets/lotties/water_drop.json',      
                    height: size.width*0.7,        
                 animate: true,
                 ),
               )
              ]
              ),
            )),
      ),
    );
  }
}
