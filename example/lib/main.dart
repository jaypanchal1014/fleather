import 'package:flutter/material.dart';
import 'package:flutter_fleather/flutter_fleather.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: const DemoPage(),
    );
  }
}

class DemoPage extends StatefulWidget {
  const DemoPage({super.key});

  @override
  State<DemoPage> createState() => _DemoPageState();
}

class _DemoPageState extends State<DemoPage> {
  /// CONTROLLER
  final controller = Controller();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Rich Editor')),

      body: Column(
        children: [
          /// TOOLBAR
          Toolbar(controller: controller),

          const Divider(height: 1),

          /// EDITOR
          Expanded(child: Editor(controller: controller)),
        ],
      ),
    );
  }
}
