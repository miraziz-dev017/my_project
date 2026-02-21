import 'package:flutter/material.dart';

class LampPage extends StatefulWidget {
  const LampPage({super.key});

  @override
  State<LampPage> createState() => _LampPageState();
}

class _LampPageState extends State<LampPage> {
  int count = 0;
  bool lamp = false;
  Color? colorOff = Colors.grey;
  Color? colorOn = Colors.yellowAccent;

  void bosildi() {
    count++;
    print("$count");
    setState(() {});
  }

  /// jarayon

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lamp ? colorOff : colorOn,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              lamp ? Icons.lightbulb : Icons.lightbulb_outline_sharp,
            ),
            SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: () {},
              child: Text("+", style: TextStyle()),
            ),
          ],
        ),
      ),
    );
  }
}
