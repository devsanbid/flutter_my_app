import 'package:flutter/material.dart';
import 'package:my_app/models/si_model.dart';

class SiView extends StatefulWidget {
  const SiView({super.key});

  @override
  State<SiView> createState() => _SiViewState();
}

class _SiViewState extends State<SiView> {
  int principal = 0;
  int time = 0;
  int rate = 0;

  double interest = 0;

  late SiModel si;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Interest find")),
      body: Column(
        children: [
          TextField(
            onChanged: (value) {
              principal = int.tryParse(value) ?? 0;
            },
            decoration: InputDecoration(
              labelText: "Enter a principal: ",
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 15),
          TextField(
            onChanged: (value) {
              rate = int.tryParse(value) ?? 0;
            },

            decoration: InputDecoration(
              labelText: "Enter a rate: ",
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 15),
          TextField(
            onChanged: (value) {
              time = int.tryParse(value) ?? 0;
            },

            decoration: InputDecoration(
              labelText: "Enter a time: ",
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 15),

          ElevatedButton(
            onPressed: () {
              si = SiModel(princial: principal, time: time, rate: rate);

              setState(() {
                interest = si.interest();
              });
            },
            child: Text("Calculate"),
          ),
          Text("interest: $interest "),
        ],
      ),
    );
  }
}
