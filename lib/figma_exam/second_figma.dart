import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_project/figma_exam/third_figma.dart';
import 'package:pinput/pinput.dart';
import 'package:slide_countdown/slide_countdown.dart';

class SecondFigma extends StatefulWidget {
  const SecondFigma({super.key});

  @override
  State<SecondFigma> createState() => _SecondFigmaState();
}

class _SecondFigmaState extends State<SecondFigma> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(CupertinoIcons.back),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Center(
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      "Enter OTP Code 🔐",
                      style: GoogleFonts.nunito(
                        fontWeight: FontWeight.bold,
                        fontSize: 27,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      "We've sent a one-time code (OTP) to your \nemail address. Please enter the code below to\n proceed.",
                    ),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Pinput(),
                SizedBox(
                  height: 15,
                ),
                Row(
                  children: [
                    Text("You can resend the code in"),
                    SizedBox(
                      width: 10,
                    ),
                    SlideCountdown(
                      duration: Duration(seconds: 60),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text("seconds"),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Text("Resend code"),
                Spacer(),
                ClipRRect(
                  child: GlassmorphicContainer(
                    width: 300,
                    height: 60,
                    borderRadius: 20,
                    blur: 15,
                    alignment: Alignment.center,
                    border: 1,
                    linearGradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.white.withOpacity(0.1),
                        Colors.white.withOpacity(0.05),
                      ],
                    ),
                    borderGradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.white.withOpacity(0.5),
                        Colors.white.withOpacity(0.5),
                      ],
                    ),
                    child: CupertinoButton(
                      color: Colors.blue,
                      child: Center(
                        child: Text(
                          "Next",
                          style: GoogleFonts.nunito(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ),
                      onPressed: () {
                        Get.to((ThirdFigma()));
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
