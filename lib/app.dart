import 'package:flutter/material.dart';
import 'package:my_app/views/area_of_circle_view.dart';
import 'package:my_app/views/arithmetic_view.dart';
import 'package:my_app/views/dashboard_view.dart';
import 'package:my_app/views/si_view.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: SiView());
  }
}
