import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:roarmagic/app_controller.dart';
import 'package:roarmagic/Screens/Tab.dart';
import 'package:roarmagic/Screens/Welcome.dart';
import 'package:roarmagic/Screens/auth/login.dart';

class Splash extends StatelessWidget {
  final AppController appController = Get.find<AppController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (appController.isLoading.value) {
        return Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: Container(
                  height: 120,
                  width: 200,
                  child: Image.asset(
                    "asset/roarLogo-BP.png",
                    fit: BoxFit.contain,
                  )),
            ));
      } else if (!appController.isRegistered.value) {
        return Login();
      } else if (!appController.isAuth.value) {
        return Welcome();
      } else {
        return Tabbar(null, null);
      }
    });
  }
}
