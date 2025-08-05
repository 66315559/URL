import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ปฏิบัติการบทที่ 5 - Layouts'),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(8.0),
                children: <Widget>[
                  Container(
                      height: 50,
                      color: Colors.amber[600],
                      child: const Center(child: Text('Entry A'))),
                  Container(
                      height: 50,
                      color: Colors.amber[500],
                      child: const Center(child: Text('Entry B'))),
                  Container(
                      height: 50,
                      color: Colors.amber[400],
                      child: const Center(child: Text('Entry C'))),
                  Container(
                      height: 50,
                      color: Colors.amber[300],
                      child: const Center(child: Text('Entry D'))),
                  Container(
                      height: 50,
                      color: Colors.amber[200],
                      child: const Center(child: Text('Entry E'))),
                  Container(
                      height: 50,
                      color: Colors.amber[100],
                      child: const Center(child: Text('Entry F'))),
                  // Add more entries to test scrolling
                  Container(
                      height: 50,
                      color: Colors.amber[50],
                      child: const Center(child: Text('Entry G'))),
                  Container(
                      height: 50,
                      color: Colors.amber[300],
                      child: const Center(child: Text('Entry H'))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
