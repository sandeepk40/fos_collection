import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fos_collection/features/account_details/presentation/ui/accounts_details_screen.dart';
import 'package:fos_collection/features/accounts/presentation/bloc/account_listing_bloc.dart';
import 'package:fos_collection/features/accounts/presentation/ui/accounts_listing_screen.dart';

import '../../../account_details/presentation/bloc/account_details_bloc.dart';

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
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) {
                      return BlocProvider(
                        create: (context) => AccountListingBloc(null)
                          ..add(GetAccountListingEvent()),
                        child: AccountsScreen(),
                      );
                    }));
                  },
                  child: const Text("Account Listing Page")),
              TextButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) {
                      return BlocProvider(
                        create: (context) => AccountDetailsBloc()
                          ..add(const GetAccountDetailsEvent(hpaNumber: '')),//TODO:needs to pass HPA account number
                        child: const AccountDetailsScreen(),
                      );
                    }));
                  },
                  child: const Text("Account Details Page"))
            ],
          ),
        ),
      ),
    );
  }
}
