import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: AppScreen(),
    );
  }
}

class AppScreen extends StatefulWidget {
  @override
  _AppScreenState createState() => _AppScreenState();
}

class _AppScreenState extends State<AppScreen> {
  int _counter = 0;
  String _dikr = "المسبحة الالكترونية";

  void _onButtonPressed(String phrase) {
    setState(() {
      // If you pressed a different phrase → reset counter
      if (_dikr != phrase) {
        _dikr = phrase;
        _counter = 0;
      } else {
        // If same phrase → increase counter
        _counter++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("المسبحة"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_dikr, style: TextStyle(fontSize: 32)),
            Text('$_counter', style: TextStyle(fontSize: 70)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _onButtonPressed("سبحان الله"),
              child: Text("سبحان الله"),
            ),
            ElevatedButton(
              onPressed: () => _onButtonPressed("الحمد لله"),
              child: Text("الحمد لله"),
            ),
            ElevatedButton(
              onPressed: () => _onButtonPressed("الله أكبر"),
              child: Text("الله أكبر"),
            ),
          ],
        ),
      ),
    );
  }
}
