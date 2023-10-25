import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fos_collection/features/accounts/presentation/bloc/account_listing_bloc.dart';
import 'package:fos_collection/features/accounts/presentation/ui/accounts_listing_screen.dart';
import 'package:fos_collection/features/accountsync/data/repository_impl/accountsync_manager_impl.dart';

import '../../../accountsync/data/repository_impl/accountsync_repository_impl.dart';
import '../bloc/collection_home_bloc.dart';
import "package:storage/storage_manager.dart";

class CollectionHomeScreen extends StatefulWidget {
  final Function? onSwitchBack;

  const CollectionHomeScreen({super.key, this.onSwitchBack});

  @override
  State<CollectionHomeScreen> createState() => _CollectionHomeScreenState();
}

class _CollectionHomeScreenState extends State<CollectionHomeScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (context) => CollectionHomeBloc(
            accountSyncManager: AccountSyncManagerImpl(
                accountSyncRepository: AccountSyncRepositoryImpl(),
                storage: Storage.localManager))
          ..add(const StartAccountSyncEvent()),
        child: Scaffold(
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
          body: BlocConsumer<CollectionHomeBloc, CollectionHomeState>(
            listener: (context, state) {
              // TODO: implement listener
            },
            builder: (context, state) {
              if (state is CollectionHomeLoadedState) {
                return Center(
                  child: Column(
                    children: [
                      TextButton(
                          onPressed: () {}, child: const Text("My Account")),
                      TextButton(
                          onPressed: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
                              return BlocProvider(
                                create: (context) => AccountListingBloc(null)
                                  ..add(GetAccountListingEvent()),
                                child: const AccountsScreen(),
                              );
                            }));
                          },
                          child: const Text("Account Listing Page"))
                    ],
                  ),
                );
              } else {
                return const Center(child: CircularProgressIndicator());
              }
            },
          ),
        ),
      ),
    );
  }
}
