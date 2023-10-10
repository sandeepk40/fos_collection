import 'package:flutter/material.dart';
import 'package:fos_collection/fos_collection.dart';

void main() {
  runApp(const MaterialApp(home: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Example App'),
      ),
      body: Center(
        child: TextButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => CollectionHomeScreen(
                    onSwitchBack: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              );
            },
            child: const Text("Go to Collection App")),
      ),
    );
  }
}
