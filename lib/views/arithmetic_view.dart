import 'package:flutter/material.dart';
import 'package:my_app/models/arithmetic_model.dart';

class ArithmeticView extends StatefulWidget {
  const ArithmeticView({super.key});

  @override
  State<ArithmeticView> createState() => _ArithmeticViewState();
}

class _ArithmeticViewState extends State<ArithmeticView> {
  int a = 0;
  int b = 0;
  int result = 0;
  late ArithmeticModel arithmeticModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(title: Text("Arithmetic")),
      body: Column(
        children: [
          TextField(
            onChanged: (value) {
              a = int.tryParse(value) ?? 0;
            },
            decoration: InputDecoration(
              labelText: "Enter a first number:",
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 10),
          TextField(
            onChanged: (value) {
              b = int.tryParse(value) ?? 0;
            },

            decoration: InputDecoration(
              labelText: "Enter a second number:",
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 10),
          TextButton(
            onPressed: () {
              arithmeticModel = ArithmeticModel(a: a, b: b);
              setState(() {
                result = arithmeticModel.add();
              });
            },
            child: Text("Calculate"),
          ),
          Text("Result: $result"),
        ],
      ),
    );
  }
}
