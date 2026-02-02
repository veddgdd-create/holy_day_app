import 'package:flutter/material.dart';
import 'package:holy_day_app/Data/core.dart';
import 'package:holy_day_app/custom_widget.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  int round = 0;
  int tasbehNumber = 0;
  int index = 30;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: Colors.lightBlueAccent,
          gradient: LinearGradient(
            colors: [Colors.green, Colors.lightBlueAccent],
          ),
          border: Border.all(color: Colors.black, width: 6),
          boxShadow: [BoxShadow(color: Colors.white)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            cardApp(
              round: round,
              tasbehNumber: tasbehNumber,
              index: index,
              backonpressed: () {
                if (index != Tasbeh.length - 1) {
                  index--;
                  round = 0;
                  tasbehNumber = 0;
                  setState(() {});
                }
              },
              forwardonpressed: (() {
                if (index != Tasbeh.length - 1) {
                  index++;
                  round = 0;
                  tasbehNumber = 0;
                  setState(() {});
                }
              }),
            ),
            Text(
              "Round : $round",
              style: TextStyle(
                color: Colors.amber,
                fontSize: 25,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              "30 /  $tasbehNumber",
              style: TextStyle(
                color: Colors.amber,
                fontSize: 25,
                fontWeight: FontWeight.w500,
              ),
            ),
            Spacer(),
            Row(
              children: [
                TextButton(
                  onPressed: () {
                    round = 0;
                    index = 0;
                    tasbehNumber = 0;
                    setState(() {});
                  },
                  child: Text(
                    "Reset",
                    style: TextStyle(
                      color: Colors.lime,
                      fontSize: 35,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            InkWell(
              onTap: () {
                if (tasbehNumber != 30) {
                  tasbehNumber++;
                  setState(() {});
                } else {
                  tasbehNumber = 0;
                  round++;
                }
              },
              child: CircleAvatar(
                radius: 80,
                backgroundColor: Colors.amber,
                child: Text(
                  "قدِس يومك",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 25,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
