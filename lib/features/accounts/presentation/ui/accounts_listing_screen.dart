import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/core/constants/app_sizes.dart';
import 'package:fos_collection/core/constants/app_strings.dart';
import 'package:fos_collection/core/styles/app_styles.dart';
import 'package:fos_collection/features/accounts/presentation/bloc/account_listing_bloc.dart';
import 'package:fos_collection/features/accounts/presentation/ui/components/account_listing_card.dart';
import 'package:fos_collection/features/widgets/custom_app_bar.dart';

class AccountsScreen extends StatefulWidget {
  const AccountsScreen({super.key});
  @override
  State<AccountsScreen> createState() => _AccountsScreenState();
}

class _AccountsScreenState extends State<AccountsScreen> {
  int caseCount = 0;

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_loadMoreData);
  }

  void _loadMoreData() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(whiteColor),
      appBar: CustomAppBar(
        title: allocatedAccounts,
        subTitle: '$caseCount cases',
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
        leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            tooltip: 'BackIcon',
            onPressed: () {
              Navigator.pop(context);
            }),
        backgroundColour: Colors.grey.shade200,
        titleSpacing: size10,
        titleStyle: textStyleRegularW500(const Color(primaryColor), size16),
        subTitleStyle: textStyleRegularW400(const Color(primaryColor), size12),
      ),
      body: BlocConsumer<AccountListingBloc, AccountListingState>(
        builder: (BuildContext context, AccountListingState state) {
          if (state is AccountListingLoadedState) {
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: state.listAccounts.length,
                    // Adjust the number of cards as needed
                    itemBuilder: (BuildContext context, int index) {
                      // Pass the values for PTP, Cycle Due, and Follow Up
                      return AccountListingCard(
                          accountListingEntity: state.listAccounts[index]);
                    },
                  ),
                ),
              ],
            );
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
        listener: (BuildContext context, AccountListingState state) {},
      ),
    );
  }
}
