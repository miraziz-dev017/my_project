import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';

class FirstQuestion extends StatefulWidget {
  const FirstQuestion({super.key});

  @override
  State<FirstQuestion> createState() => _FirstQuestionState();
}

class _FirstQuestionState extends State<FirstQuestion> {
  List<String> locations = [
    "https://www.shutterstock.com/image-photo/sun-sets-behind-mountain-ranges-600nw-2479236003.jpg",
    "https://static.vecteezy.com/system/resources/thumbnails/052/076/990/small/dew-drops-on-grass-with-sunrise-and-mountains-in-the-background-naturegraphy-photo.jpeg",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTl37Ha8cXj2c-sdAN1bfoPl31dXDgypc55Kw&s",
  ];
  List<String> locationsName = ["France, Paris", "Tokyo, Japan", "SsanJ"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Discover Places",
          style: GoogleFonts.nunito(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        actions: [
          Icon(
            Icons.search,
            fontWeight: FontWeight.w600,
          ),
          Padding(
            padding: EdgeInsets.only(right: 25),
          ),
        ],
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
                      "Popular Destinations",
                      style: GoogleFonts.nunito(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 30),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(
                          Icons.chevron_left,
                          fontWeight: FontWeight.bold,
                          size: 30,
                        ),
                        Icon(
                          Icons.chevron_right,
                          fontWeight: FontWeight.bold,
                          size: 30,
                        ),
                      ],
                    ),
                  ],
                ),
                CarouselSlider(
                  options: CarouselOptions(
                    height: 300,
                    autoPlay: true,
                    autoPlayInterval: Duration(seconds: 10),
                    enlargeCenterPage: true,
                    viewportFraction: 1,
                  ),
                  items: locations
                      .map(
                        (value1) => ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(24),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
