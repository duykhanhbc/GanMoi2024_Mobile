
import 'package:dichvukhanghang/screens/login/login.dart';
import 'package:dichvukhanghang/utils/asset_strings.dart';
import 'package:dichvukhanghang/utils/sizes.dart';
import 'package:dichvukhanghang/utils/strings.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4)).then((value) => {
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
                    Container(

                      child: SizedBox(
                        height: size.height*0.6,
                        child: Lottie.asset(
                          AppAsset.splashAnimation,
                          animate: true,
                        ),
                      ),
                    ),
                    Container(
                      child: Lottie.asset(
                        AppAsset.waterDropAnimation,
                        height: size.height*0.3,
                        animate: true,
                      ),
                    ),
                    Container(
                      alignment: Alignment.center,
                        height: size.height*0.1,
                      child: Text(AppString.appVersion,style: TextStyle(
                        fontWeight: FontWeight.bold
                      ),)
                    )
                  ]
              ),
            )),
      ),
    );
  }
}
