import 'package:flutter/material.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              labelText: "Enter a first number:",
              border: OutlineInputBorder(),
            ),
          ),
          TextField(),
          TextButton(onPressed: () {}, child: Text("Calculate")),
          Text("Result"),
        ],
      ),
    );
  }
}
