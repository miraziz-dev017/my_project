import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_project/figma_exam/fourth_page.dart';

class ThirdFigma extends StatefulWidget {
  const ThirdFigma({super.key});

  @override
  State<ThirdFigma> createState() => _ThirdFigmaState();
}

class _ThirdFigmaState extends State<ThirdFigma> {
  bool eye = true;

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
                      "Secure Your Account 🔒",
                      style: GoogleFonts.nunito(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      "Set a new password for your account.\n Make sure it's secure and easy for you to remember.",
                    ),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Text(
                      "New Password",
                      style: GoogleFonts.nunito(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                TextField(
                  obscureText: eye,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock),
                    suffix: CupertinoButton(
                      child: Icon(
                        eye
                            ? CupertinoIcons.eye
                            : CupertinoIcons.eye_slash_fill,
                      ),
                      onPressed: () {
                        if (eye = true) {
                          eye = false;
                        } else if (eye == false) {
                          eye = true;
                        }
                        setState(() {});
                      },
                    ),
                  ),
                ),
                Row(
                  children: [
                    Text(
                      "Confirm Password",
                      style: GoogleFonts.nunito(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 5,
                ),
                TextField(
                  obscureText: eye,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock),
                    suffix: CupertinoButton(
                      child: Icon(
                        eye
                            ? CupertinoIcons.eye
                            : CupertinoIcons.eye_slash_fill,
                      ),
                      onPressed: () {
                        if (eye = true) {
                          eye = false;
                        } else if (eye == false) {
                          eye = true;
                        }
                        setState(() {});
                      },
                    ),
                  ),
                ),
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
                          "Confirm New Password",
                          style: GoogleFonts.nunito(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ),
                      onPressed: () {
                        Get.to((FourthPage()));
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
