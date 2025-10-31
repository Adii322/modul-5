import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // helper membuat kotak warna
  Container kotakUji(Color warna) {
    return Container(
      height: 75,
      width: 75,
      color: warna,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contoh SizedBox & Spacer',
      theme: ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          title: const Text('Contoh SizedBox & Spacer'),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Row untuk demo SizedBox (jarak tetap)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  kotakUji(Colors.amber),
                  const SizedBox(width: 25, height: 25),
                  kotakUji(Colors.green),
                  const SizedBox(width: 25, height: 25),
                  kotakUji(Colors.blue),
                ],
              ),
              const SizedBox(height: 30),
              // Row untuk demo Spacer (jarak proporsional)
              Row(
                children: [
                  kotakUji(Colors.amber),
                  const Spacer(flex: 1),
                  SizedBox(width: 100, height: 100, child: kotakUji(Colors.green)),
                  const Spacer(flex: 2),
                  kotakUji(Colors.blue),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
