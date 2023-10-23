import 'package:flutter/material.dart';
import 'package:fos_collection/features/allocated_accounts/presentation/ui/allocated_accounts_screen.dart';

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
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const AllocatedAccountsPage()));
                  },
                  child: const Text("Account Listing Page"))
            ],
          ),
        ),
      ),
    );
  }
}
