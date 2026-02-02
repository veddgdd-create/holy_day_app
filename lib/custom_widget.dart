import 'package:flutter/material.dart';
import 'package:holy_day_app/Data/core.dart';

// ignore: must_be_immutable
class cardApp extends StatefulWidget {
  cardApp({
    super.key,
    required this.round,
    required this.tasbehNumber,
    required this.index,
    required this.backonpressed,
    required this.forwardonpressed,
  });
  late final int round;
  late final int tasbehNumber;
  late final int index;
  var backonpressed;
  var forwardonpressed;
  @override
  State<cardApp> createState() => _cardAppState();
}

class _cardAppState extends State<cardApp> {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      margin: EdgeInsets.all(15),
      height: 150,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            onPressed: widget.backonpressed,
            icon: Icon(Icons.arrow_back_ios_new),
          ),
          Expanded(
            child: Text(
              textAlign: TextAlign.center,
              Tasbeh[widget.index],
              maxLines: 5,
            ),
          ),
          IconButton(
            onPressed: widget.forwardonpressed,
            icon: Icon(Icons.arrow_forward_ios),
          ),
        ],
      ),
    );
  }
}
