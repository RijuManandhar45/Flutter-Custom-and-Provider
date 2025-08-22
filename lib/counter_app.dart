import 'package:flutter/material.dart';
import 'package:provider_app/counter_app2.dart';

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Center(
          child: Text(
            _count.toString(),
            style: TextStyle(fontSize: 20),
          ),
        ),
        ElevatedButton(
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => CounterApp2()));
            },
            child: Text("Next"))
      ]),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _count = _count + 1;
            print(_count);
          });
        },
        child: Text(
          "+",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
