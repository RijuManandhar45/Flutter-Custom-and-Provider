import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_app/counter_provider.dart';

class CounterApp2 extends StatefulWidget {
  CounterApp2({super.key});

  @override
  State<CounterApp2> createState() => _CounterApp2State();
}

class _CounterApp2State extends State<CounterApp2> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CounterProvider>(context, listen: false);
    return Scaffold(
      body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Center(
            child: Text(
          provider.count.toString(),
          style: TextStyle(fontSize: 20),
        )),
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
