import 'package:flutter/material.dart';

class CollectionHomeScreen extends StatefulWidget {
  final Function? onSwitchBack;

  const CollectionHomeScreen({super.key, this.onSwitchBack});

  @override
  State<CollectionHomeScreen> createState() => _CollectionHomeScreenState();
}

class _CollectionHomeScreenState extends State<CollectionHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Collection App"),
          actions: [
            IconButton(
              onPressed: () {
                widget.onSwitchBack?.call();
              },
              icon: const Icon(Icons.logout),
            ),
          ],
        ),
        body: Center(
          child: Column(
            children: [
              TextButton(onPressed: () {}, child: const Text("My Account")),
              TextButton(
                  onPressed: () {}, child: const Text("Account Listing Page"))
            ],
          ),
        ),
      ),
    );
  }
}
