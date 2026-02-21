import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NewFigma2 extends StatefulWidget {
  const NewFigma2({super.key});

  @override
  State<NewFigma2> createState() => _NewFigma2State();
}

class _NewFigma2State extends State<NewFigma2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Image.asset("mask_group.png", height: 50),
        actions: [
          Image.asset("skip.png"),
          SizedBox(width: 10),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              RichText(
                text: TextSpan(
                  text: "Find",
                  style: GoogleFonts.nunito(
                    color: Color(0xff252B5C),
                    fontWeight: FontWeight.w500,
                    fontSize: 25,
                  ),
                  children: [
                    TextSpan(
                      text: " perfect choice ",
                      style: GoogleFonts.nunito(
                        color: Color(0xff204D6C),
                        fontWeight: FontWeight.w800,
                        fontSize: 25,
                      ),
                    ),
                    TextSpan(
                      text: "for your future house",
                      style: GoogleFonts.nunito(
                        color: Color(0xff252B5C),
                        fontWeight: FontWeight.w500,
                        fontSize: 25,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    "Lorem ipsum dolor sit amet, consecteturadipiscing\nelit, sed.",
                    textAlign: TextAlign.start,
                    style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color: Color(0xff53587A),
                    ),
                  ),
                ],
              ),
              Spacer(),
              Stack(
                children: [
                  Image.asset(
                    "rectangle7.png",
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    bottom: 30,
                    left: 16,
                    child: Container(
                      height: 54,
                      width: 54,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.white,
                      ),
                      child: Icon(Icons.arrow_back),
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Positioned(
                    bottom: 30,
                    right: 70,
                    child: Container(
                      height: 54,
                      width: 190,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Color(0xff8BC83F),
                      ),
                      child: Center(
                        child: Text(
                          "Next",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.nunito(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xffffffff),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
