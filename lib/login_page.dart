import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool checked = false;
  bool eye = false;
  List<String> socials = [
    "assets/google_icon.png",
    "assets/apple.png",
    "assets/facebook_icon.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 40, top: 40),
                  child: Row(
                    children: [
                      Text(
                        "Login to your\nAccount",
                        style: GoogleFonts.nunito(
                          fontSize: 48,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff000000),
                        ),
                      ),
                    ],
                  ),
                ),
                TextField(
                  decoration: InputDecoration(
                    fillColor: Color(0xffECECEC),
                    filled: true,
                    prefixIcon: Icon(Icons.email),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xffBC0063),
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                TextField(
                  obscureText: eye,
                  decoration: InputDecoration(
                    fillColor: Color(0xffECECEC),
                    filled: true,
                    prefixIcon: Icon(Icons.lock),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xffBC0063),
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    suffixIcon: CupertinoButton(
                      child: Icon(
                        eye
                            ? CupertinoIcons.eye
                            : CupertinoIcons.eye_slash_fill,
                      ),
                      onPressed: () {
                        if (eye == true) {
                          eye = false;
                        } else if (eye == false) {
                          eye = true;
                        }
                        setState(() {});
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Checkbox(
                        value: checked,
                        onChanged: (value) {
                          checked = value!;
                          setState(() {});
                        },
                        activeColor: Color(0xffBC0063),
                        checkColor: Color(0xffffffff),
                      ),
                      Text(
                        "Remember me",
                        style: GoogleFonts.nunito(
                          fontSize: 18,
                          color: Color(0xffBC0063),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 15.7,
                    shadowColor: Colors.green,
                    backgroundColor: Color(0xffBC0063),
                    fixedSize: Size(337, 53),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(50)),
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(
                      SnackBar(content: Text("button is pressed")),
                    );
                  },
                  child: Text("Sign in", style: TextStyle(color: Colors.white)),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 30),
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      "Forgot the password?",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(child: Divider()),
                    SizedBox(width: 12),
                    Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: Text(
                        "or continue with",
                        style: GoogleFonts.nunito(
                          fontSize: 18,
                          color: Color(0xff616161),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Divider(),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 30, bottom: 30),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset("facebook_icon.png"),
                      Image.asset("google_icon.png"),
                      Image.asset("apple.png"),
                    ],
                  ),
                ),
                RichText(
                  text: TextSpan(
                    text: "Already have an account? ",
                    style: GoogleFonts.nunito(
                      color: Color(0xff9C9494),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                    children: [
                      TextSpan(
                        text: "Sign up",
                        style: GoogleFonts.nunito(color: Color(0xffBC0063)),
                      ),
                    ],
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
