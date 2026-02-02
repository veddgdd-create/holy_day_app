import 'package:flutter/material.dart';
import 'package:holy_day_app/Data/app.dart';

void main() {
  runApp(TasbehApp());
}

class TasbehApp extends StatelessWidget {
  const TasbehApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: App());
  }
}
