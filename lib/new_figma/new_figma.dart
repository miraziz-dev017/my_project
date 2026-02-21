import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_project/new_figma/new_figma2.dart';

class NewFigma extends StatefulWidget {
  const NewFigma({super.key});

  @override
  State<NewFigma> createState() => _NewFigmaState();
}

class _NewFigmaState extends State<NewFigma> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            color: Color(0xff1F4C6B),
            height: double.infinity,
            width: double.infinity,
            child: Opacity(
              opacity: 0.6,
              child: Image.asset(
                "background.png",
                fit: BoxFit.cover,
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(child: Image.asset("mask_group.png")),
                Text(
                  "Rise\nReal Estate",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.nunito(
                    fontWeight: FontWeight.w700,
                    color: Color(0xffFFFFFF),
                    fontSize: 36,
                  ),
                ),
                Spacer(),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 50, horizontal: 16),
                  child: SizedBox(
                    height: 54,
                    width: 210,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xff8BC83F),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      onPressed: () {
                        Get.to(NewFigma2());
                      },
                      child: Text(
                        "let's start",
                        style: GoogleFonts.nunito(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                Text(
                  "Made with love\nv.1.0",
                  style: GoogleFonts.nunito(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Color(0xffFFFFFF),
                  ),
                ),
                SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
