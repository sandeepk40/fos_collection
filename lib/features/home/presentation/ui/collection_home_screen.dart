import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/allocated_accountsync/data/repository_impl/ptp_mom_master_data_repository_impl.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/record_ptp_mom_screen.dart";
import "package:fos_collection/features/landing/presentation/bloc/landing/landing_page_bloc.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:dls/assets/app_asset.dart";
import "../../../allocated_accountsync/data/repository_impl/allocated_accountsync_manager_impl.dart";
import "../../../allocated_accountsync/data/repository_impl/allocated_accountsync_repository_impl.dart";
import "../../../ptp_mom/presentation/bloc/record_ptp_mom_bloc.dart";
import "../../../landing/presentation/ui/screens/home_bottom_navigation.dart";
import "../bloc/collection_home_bloc.dart";
import "../../../allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "../../../../core/constants/app_constants.dart";

class CollectionHomeScreen extends StatefulWidget {
  final int appBuildNumber;
  final Function? onSwitchBack;

  const CollectionHomeScreen(
      {super.key, required this.appBuildNumber, this.onSwitchBack});

  @override
  State<CollectionHomeScreen> createState() => _CollectionHomeScreenState();
}

class _CollectionHomeScreenState extends State<CollectionHomeScreen> {
  @override
  void initState() {
    super.initState();
    updateAppInfo();
  }

  void updateAppInfo() {
    databaseSchemaVersion = widget.appBuildNumber;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (context) => CollectionHomeBloc(
          connectivityInfo: NetworkConnectivityInfo(),
          accountSyncManager: AllocatedAccountSyncManagerImpl(
              accountSyncRepository: AllocatedAccountSyncRepositoryImpl(),
              storage: Storage.localManager),
          ptpmomMasterDataRepositoryImpl: PTPMOMMasterDataRepositoryImpl(),
        )..add(StartAccountSyncEvent()),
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
                              return AllocatedAccountsPage();
                            }));
                          },
                          child: const Text("Account Listing Page")),
                      TextButton(
                          onPressed: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
                              return BlocProvider(
                                create: (context) => RecordPtpMomBloc(),
                                child: RecordPtpMomScreen(
                                  isFromLandingPage: true,
                                ),
                              );
                            }));
                          },
                          child: const Text("Record PTP/MOM")),
                    ],
                  ),
                );
              } else {
                return Center(
                  child: ImageViewWidget(
                    asset: AppAsset.circular_loader,
                    height: 60,
                    width: 60,
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
