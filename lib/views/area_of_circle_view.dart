import 'package:flutter/material.dart';
import 'package:my_app/models/circle_model.dart';

class AreaOfCircleView extends StatefulWidget {
  const AreaOfCircleView({super.key});

  @override
  State<AreaOfCircleView> createState() => _AreaOfCircleViewState();
}

class _AreaOfCircleViewState extends State<AreaOfCircleView> {
  double radius = 0;
  double ans = 0;

  late AreaOfCircleModel cm;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Interest find")),
      body: Column(
        children: [
          TextField(
            onChanged: (value) {
              radius = double.tryParse(value) ?? 0;
            },
            decoration: InputDecoration(
              labelText: "Enter a raidus: ",
              border: OutlineInputBorder(),
            ),
          ),

          ElevatedButton(
            onPressed: () {
              cm = AreaOfCircleModel(r: radius);

              setState(() {
                ans = cm.calculateArea();
              });
            },
            child: Text("Calculate"),
          ),
          Text("area: $ans"),
        ],
      ),
    );
  }
}
