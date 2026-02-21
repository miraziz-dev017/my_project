import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ThirdQuestion extends StatefulWidget {
  const ThirdQuestion({super.key});

  @override
  State<ThirdQuestion> createState() => _ThirdQuestionState();
}

class _ThirdQuestionState extends State<ThirdQuestion> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                decoration: InputDecoration(
                  labelText: "Mahsulot nomi",
                  prefixIcon: Icon(Icons.shopping_cart),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Narx",
                  prefixIcon: Icon(Icons.monetization_on),
                  suffix: Text("so'm"),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              SizedBox(
                height: 200,
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.only(top: 70, bottom: 70),
                    labelText: "Tavsif",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        16,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 60,
                width: 300,
                child: CupertinoButton(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.blue,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Mahsulot qoshildi"),
                        backgroundColor: Colors.blue,
                      ),
                    );
                  },
                  child: Text(
                    "Maxsulot qoshish",
                    style: GoogleFonts.nunito(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
