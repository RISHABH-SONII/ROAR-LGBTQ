import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:roarmagic/Screens/UserName.dart';
import 'package:roarmagic/Screens/ageVerification.dart';
import 'package:roarmagic/main.dart';
import 'package:roarmagic/utils/colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:roarmagic/Screens/Tab.dart';
import 'package:roarmagic/utils/common.dart';
import 'package:roarmagic/utils/configs.dart';
import 'package:url_launcher/url_launcher.dart';

class Welcome extends StatefulWidget {
  @override
  _WelcomeState createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: black,
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  ListTile(
                    contentPadding: EdgeInsets.all(8),
                    title: Text(
                      "Welcome to ROAR....\nPlease follow these House Rules."
                          .tr()
                          .toString(),
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: white),
                    ),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.all(8),
                    title: Text(
                      "Be yourself.".tr().toString(),
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: white),
                    ),
                    subtitle: Text(
                      "Use your real pix. If you lie, we ban. Filters are permitted, but catfishing is not cool."
                          .tr()
                          .toString(),
                      style: TextStyle(fontSize: 17, color: white),
                    ),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.all(8),
                    title: Text(
                      "Play nice.".tr().toString(),
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: white),
                    ),
                    subtitle: Text(
                      "Be an asshole and we ban you. You can be a bitch, but know the limits. If you are blocked by more than 6 individual accounts, you are the asshole and we will ban you."
                          .tr()
                          .toString(),
                      style: TextStyle(fontSize: 17, color: white),
                    ),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.all(8),
                    title: Text(
                      "Stay safe.".tr().toString(),
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: white),
                    ),
                    subtitle: Text(
                      "Never give out personal information. Don't be stupid and you won't get scammed."
                          .tr()
                          .toString(),
                      style: TextStyle(
                        color: white,
                        fontSize: 17,
                      ),
                    ),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.all(8),
                    title: Text(
                      "Be proactive.".tr().toString(),
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: white),
                    ),
                    subtitle: RichText(
                      text: TextSpan(
                        children: [
                          WidgetSpan(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 4.0),
                              child: Text(
                                "But don't bother us with your petty crap. \nYou are all provided with a block button. Use it. If it's not illegal, we don't want to hear about it. "
                                    .tr()
                                    .toString(),
                                style: TextStyle(
                                  color: white,
                                  fontSize: 17,
                                ),
                              ),
                            ),
                          ),
                          TextSpan(
                            text: "\n\nPrivacy-policy: ",
                            style: TextStyle(color: white, fontSize: 17),
                          ),
                          TextSpan(
                            recognizer: TapGestureRecognizer()
                              ..onTap = () async {
                                commonLaunchUrl(UPDATED_PRIVACY_POLICY_URL,
                                    launchMode: LaunchMode.externalApplication);
                                // final Uri email = Uri.parse(
                                //     "https://sites.google.com/view/prawn-star-wannabe/home");
                                // if (await canLaunchUrl(email)) {
                                //   await launchUrl(email,
                                //       mode: LaunchMode.externalApplication);
                                // } else {
                                //   print("Could not launch privacy-policy");
                                // }
                              },
                            text: "Click-here",
                            style: TextStyle(
                                decoration: TextDecoration.underline,
                                color: deepSkyBlue,
                                fontSize: 17,
                                overflow: TextOverflow.clip),
                          )
                          // TextSpan(
                          //   recognizer: TapGestureRecognizer()
                          //     ..onTap = () async {
                          //       final Uri email = Uri.parse(
                          //           "https://sites.google.com/view/prawn-star-wannabe/home");
                          //       if (await canLaunchUrl(email)) {
                          //         await launchUrl(email,
                          //             mode: LaunchMode.externalApplication);
                          //       } else {
                          //         print("Could not launch privacy-policy");
                          //       }
                          //     },
                          //   text: "Click-here",
                          //   style: TextStyle(
                          //       decoration: TextDecoration.underline,
                          //       color: deepSkyBlue,
                          //       fontSize: 17,
                          //       overflow: TextOverflow.clip),
                          // ),
                        ],
                      ),
                    ),
                  ),

                  // Padding(
                  //   padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  //   child: RichText(text: TextSpan(children: [
                  //     TextSpan(
                  //       text: "\nPrivacy-policy: ",
                  //       style: TextStyle(fontWeight: FontWeight.w700,color: white, fontSize: 18),
                  //     ),
                  //     TextSpan(
                  //       recognizer: TapGestureRecognizer()
                  //         ..onTap = () async {
                  //           final Uri email = Uri.parse(
                  //               "mailto:pornstarwannabedating@gmail.com");
                  //           if (await canLaunchUrl(email)) {
                  //             await launchUrl(email,
                  //                 mode: LaunchMode.externalApplication);
                  //           } else {
                  //             print("Could not launch privacy-policy");
                  //           }
                  //         },
                  //       text: "Click-here",
                  //       style: TextStyle(
                  //           decoration: TextDecoration.underline,
                  //           color: deepSkyBlue,
                  //           fontSize: 17,
                  //           overflow: TextOverflow.clip),
                  //     )
                  //   ])),
                  // ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 40, top: 50),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: InkWell(
                        child: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(25),
                                gradient: LinearGradient(
                                    begin: Alignment.topRight,
                                    end: Alignment.bottomLeft,
                                    colors: [
                                      primaryColor.withOpacity(.5),
                                      primaryColor.withOpacity(.8),
                                      primaryColor,
                                      primaryColor
                                    ])),
                            height: MediaQuery.of(context).size.height * .065,
                            width: MediaQuery.of(context).size.width * .75,
                            child: Center(
                                child: Text(
                              "GOT IT".tr().toString(),
                              style: TextStyle(
                                  fontSize: 15,
                                  color: textColor,
                                  fontWeight: FontWeight.bold),
                            ))),
                        onTap: () async {
                          bool isVerified = appStore.isDocumentVerified.validate();
                          if(isVerified){
                            String displayName =
                                '${appStore.userName.validate()}';
                            if (displayName != "") {
                              Navigator.push(
                                  context,
                                  CupertinoPageRoute(
                                    builder: (context) => Tabbar(null, null),
                                  ));
                            } else {
                              Navigator.push(
                                  context,
                                  CupertinoPageRoute(
                                      builder: (context) => UserName()));
                            }
                          }else{
                            List<CameraDescription> cameras = await availableCameras();
                            CameraDescription frontCamera = cameras.firstWhere(
                                  (camera) => camera.lensDirection == CameraLensDirection.front,
                            );

                            Navigator.push(
                              context,
                              CupertinoPageRoute(
                                builder: (context) => AgeVerificationScreen(frontCamera),
                              ),
                            );
                          }

                        },
                      ),
                    ),
                  )
                ],
              ),
            ),
          )),
    );
  }
}
