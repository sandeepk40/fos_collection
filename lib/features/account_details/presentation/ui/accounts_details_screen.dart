import "package:dls/assets/constants.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import 'package:flutter/material.dart';
import "package:dls/widgets/appbar/appbar_widget.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/assets/app_asset.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/core/constants/app_colors.dart";
import "package:fos_collection/features/account_details/domain/entities/accordion_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/account_details/presentation/bloc/account_details_bloc.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/borrower_widget.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/contact_action_item_widget.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/co_borrower_guarantor_widget.dart";
import "components/accordion_widget.dart";
import "components/tab_widget.dart";

class AccountDetailsScreen extends StatefulWidget {
  const AccountDetailsScreen({Key? key}) : super(key: key);

  @override
  State<AccountDetailsScreen> createState() => _AccountDetailsScreenState();
}

class _AccountDetailsScreenState extends State<AccountDetailsScreen>
    with TickerProviderStateMixin {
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
                        //height: MediaQuery.of(context).size.height * 0.6,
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
                                      state
                                              .accountDetailsEntity
                                              .customerDetailsEntity
                                              ?.firstName ??
                                          '',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayLarge
                                          ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 16,
                                              color: context.getColor(AppColor
                                                  .primary_shadow_black)),
                                    ),
                                    subtitle: Text(
                                        state
                                                .accountDetailsEntity
                                                .customerDetailsEntity
                                                ?.clusterId ??
                                            '',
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
                                  /* Container(
                              margin: EdgeInsets.only(left: 16, right: 16),
                              child: ListTile(
                                leading: Icon(
                                  Icons.warning,
                                ),
                                title: Text("Legal initiated"),
                                trailing: Icon(Icons.arrow_forward_ios_rounded),
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(
                                    Constants.kBorderRadius10,
                                  ),
                                ),
                                color: context.getColor(
                                  AppColor.secondary_light_blue2,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Container(
                              margin: EdgeInsets.only(left: 16, right: 16),
                              child: ListTile(
                                leading: Icon(Icons.info),
                                title: Text("AFC Charges Pending"),
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(
                                    Constants.kBorderRadius10,
                                  ),
                                ),
                                color: context.getColor(
                                  AppColor.secondary_light_blue2,
                                ),
                              ),
                            ),*/
                                  const SizedBox(
                                    height: 16,
                                  ),
                                ],
                              ),
                            ),
                            verticalDivider(),
                            accountDetailsList(
                                context, state.accountDetailsEntity)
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

  Widget accountDetailsList(BuildContext context, AccountDetailsEntity entity) {
    return ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: entity.accordionsEntity?.length ?? 0,
        itemBuilder: (context, index) {
          return borrowerCoBorrowerWidget(
              context, index, entity.accordionsEntity ?? [], entity);
        });
  }

  Widget borrowerCoBorrowerWidget(BuildContext context, int index,
      List<AccordionEntity> accordions, AccountDetailsEntity entity) {
    return AccordionWidget(
      onExpansionChanged: (isExpanded) {
        context.read<AccountDetailsBloc>().add(AccountAccordionExpandEvent(
            isExpanded: isExpanded, accordionIndex: index));
      },
      isEnable: accordions[index].isEnable,
      title: accordions[index].title,
      content: accordionItem(index, entity),
      isExpanded: accordions[index].isExpanded,
    );
  }

  Widget accordionItem(int index, AccountDetailsEntity entity) {
    switch (entity.accordionsEntity![index].accordionType) {
      case AccAccordionType.borrorwerCoborrower:
        return SizedBox(
          height: 500.0,
          child: TabWidget(
              selectedIndex: 0,
              tabController: TabController(length: 3, vsync: this),
              tabTitles: entity.borrowerCoBorrowerTabs ?? [],
              tabContent: [
                BorrowerWidget(
                    borrowerTableData:
                        entity.borrowerDetailsEntity?.borrowerDetails(),
                    tableHeading:
                        entity.borrowerDetailsEntity?.borrowerTitle ?? ''),
                const CoBorrowerGuarantorWidget(),
                const CoBorrowerGuarantorWidget(),
              ]),
        );
      case AccAccordionType.paymentDetails:
        // TODO: Handle this case.
        break;
      case AccAccordionType.vehicleCollateralDetails:
        // TODO: Handle this case.
        break;
      case AccAccordionType.linkedLoanDetails:
        // TODO: Handle this case.
        break;
      case AccAccordionType.legalHistory:
        // TODO: Handle this case.
        break;
      case AccAccordionType.paymentHistory:
        // TODO: Handle this case.
        break;
      case AccAccordionType.locationHistory:
        // TODO: Handle this case.
        break;
      case AccAccordionType.bureauHistory:
        // TODO: Handle this case.
        break;
    }
    return const SizedBox();
  }
}
