import "dart:collection";

import "package:dls/assets/constants.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/assets/app_asset_context_extension.dart";

import 'package:flutter/material.dart';
import "package:dls/widgets/appbar/appbar_widget.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/assets/app_asset.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/core/constants/app_colors.dart";
import "package:fos_collection/features/account_details/presentation/bloc/account_details_bloc.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/blue_nudge.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/contact_action_item_widget.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/co_borrower_guarantor_widget.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart";

import "components/accordion_widget.dart";
import "components/tab_widget.dart";

class AccountDetailsScreen extends StatefulWidget {
  final String hpaNumber;
  const AccountDetailsScreen({Key? key, required this.hpaNumber})
      : super(key: key);

  @override
  State<AccountDetailsScreen> createState() => _AccountDetailsScreenState();
}

class _AccountDetailsScreenState extends State<AccountDetailsScreen>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: const AppBarWidget(
        titleName: 'Account Details',
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Container(
                  height: 360,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                          context
                              .getAsset(AppAsset.offer_details_background)
                              .toString(),
                          package: "dls"),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                BlocConsumer<AccountDetailsBloc, AccountDetailsState>(
                  listener: (context, state) {
                    // TODO: implement listener
                  },
                  builder: (context, state) {
                    if (state is AccountDetailsCompletedState) {
                      return Container(
                        padding: const EdgeInsets.all(Constants.kSize24),
                        child: Column(
                          children: [
                            Card(
                              clipBehavior: Clip.antiAliasWithSaveLayer,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(Constants.kSize10),
                              ),
                              color: context.getColor(AppColor
                                  .primary_white), // Set the card to transparent
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  ListTile(
                                    tileColor: kLightGreyColor,
                                    leading: const CircleAvatar(
                                        child: Icon(Icons.person)),
                                    title: Text(
                                      "${state.accountDetailsEntity.customerDetailsEntity?.firstName} ${state.accountDetailsEntity.customerDetailsEntity?.lastName}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayLarge
                                          ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 16,
                                              color: context.getColor(AppColor
                                                  .primary_shadow_black)),
                                    ),
                                    subtitle: Text('HPA: ${widget.hpaNumber}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                                color: context.getColor(AppColor
                                                    .primary_shadow_black))),
                                  ),
                                  SizedBox(
                                    height: MediaQuery.of(context).size.height *
                                        0.2,
                                    child: GridView.count(
                                      shrinkWrap: true,
                                      // Create a grid with 2 columns. If you change the scrollDirection to
                                      // horizontal, this produces 2 rows.
                                      crossAxisCount: 4,
                                      crossAxisSpacing: 2.0,
                                      mainAxisSpacing: 4.0,
                                      // Generate 100 widgets that display their index in the List.
                                      children: List.generate(
                                          state
                                                  .accountDetailsEntity
                                                  .customerDetailsEntity
                                                  ?.contactActionItemModelList
                                                  .length ??
                                              0, (index) {
                                        //TODO: add list of icon,isEnable,label
                                        return Center(
                                          child: ContactActionItemWidget(
                                            iconData: state
                                                    .accountDetailsEntity
                                                    .customerDetailsEntity
                                                    ?.contactActionItemModelList[
                                                        index]
                                                    .iconData ??
                                                Icons.filter_none,
                                            onTap: () {},
                                            label: state
                                                    .accountDetailsEntity
                                                    .customerDetailsEntity
                                                    ?.contactActionItemModelList[
                                                        index]
                                                    .label ??
                                                '',
                                          ),
                                        );
                                      }),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 16,
                                  ),
                                ],
                              ),
                            ),
                            verticalDivider(),
                            accountDetailsList(context)
                          ],
                        ),
                      );
                    } else if (state is AccountDetailsLoadingState ||
                        state is AccountDetailsInitialState) {
                      return Container(
                        padding: const EdgeInsets.all(Constants.kSize24),
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      );
                    } else {
                      return const Expanded(
                          child: Text("Something went wrong !..."));
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget verticalDivider({double height = 16}) {
    return SizedBox(
      height: height,
    );
  }

  Widget accountDetailsList(BuildContext context) {
    List<String> accountDetailsList = [
      "Borrower/Co-Borrower/Guarantor",
      "Payment Details",
      "Vehicle/Collateral Details",
      "Linked Loan Details",
      "Legal History",
      "Payment History",
      "Location History",
      "Bureau History"
    ];
    return ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: accountDetailsList.length,
        itemBuilder: (context, index) {
          return borrowerCoBorrowerWidget(context, index, accountDetailsList);
        });
  }

  Widget borrowerCoBorrowerWidget(
      BuildContext context, int index, List<String> accountDetailsList,
      {isEditable = true}) {
    return AccordionWidget(
      isEditable: index == 0 ? true : isEditable,
      isMandatory: false,
      title: accountDetailsList[index],
      content: index == 0
          ? SizedBox(
              height: 500.0,
              child: TabWidget(
                  selectedIndex: 0,
                  tabController: TabController(length: 3, vsync: this),
                  tabTitles: const [
                    'Borrower',
                    'Co-Borrower',
                    'Guarantor'
                  ],
                  tabContent: [
                    borrowerWidget(context),
                    const CoBorrowerGuarantorWidget(),
                    const CoBorrowerGuarantorWidget(),
                  ]),
            )
          : const SizedBox(),
      isExpanded: index == 0 ? true : isEditable,
    );
  }

  Widget borrowerWidget(BuildContext context) {
    LinkedHashMap<String, String> borrowerTableData = LinkedHashMap();
    borrowerTableData['CIF/Cluster ID'] = '#LORUMIPSUM';
    borrowerTableData['Name'] = '#LORUMIPSUM';
    borrowerTableData['Permenent Address'] =
        '#LORUM IPSUM LORUM IPSUM LORUM IPSUM';
    borrowerTableData['Current Address'] =
        '#LORUM IPSUM LORUM IPSUM LORUM IPSUM';
    borrowerTableData['Office Address'] =
        '#LORUM IPSUM LORUM IPSUM LORUM IPSUM';
    borrowerTableData['Mobile Number'] = 'XXXXXXXXXX';
    borrowerTableData['Alternate Mobile Number'] = 'XXXXXXXXXX';
    borrowerTableData['Customer Segmentation'] = 'Salaried';
    borrowerTableData['Customer Segmentation Sub-type'] = 'Government';
    return Padding(
      padding: const EdgeInsets.all(Constants.kSize24),
      child: Column(
        children: [
          const Flexible(child: BlueNudge(description: 'Basic Profile')),
          verticalDivider(height: 3),
          Flexible(child: TableWidget(keyValueHash: borrowerTableData)),
        ],
      ),
    );
  }
}
