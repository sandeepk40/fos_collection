import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import 'package:flutter/material.dart';
import "package:dls/colors/app_color.dart";
import "package:dls/assets/app_asset.dart";
import 'package:flutter_bloc/flutter_bloc.dart';
import "package:fos_collection/core/constants/app_colors.dart";
import "package:fos_collection/features/account_details/data/model/account_details_request_model.dart";
import "package:fos_collection/features/account_details/presentation/bloc/account_details_bloc.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/account_details_accordions_widget.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/contact_action_item_widget.dart";

class AccountDetailsScreen extends StatelessWidget {
  final String hpaNumber;

  const AccountDetailsScreen({super.key, required this.hpaNumber});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AccountDetailsBloc()
        ..add(GetAccountDetailsEvent(
            accountDetailsRequestModel:
                AccountDetailsRequestModel(hpaNumber: hpaNumber))),
      child: AccountDetailsView(
        hpaNumber: hpaNumber,
      ),
    );
  }
}

class AccountDetailsView extends StatelessWidget {
  final String hpaNumber;
  const AccountDetailsView({Key? key, required this.hpaNumber})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          'Account Details',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[
          IconButton(
            icon: Icon(
              FOSIcons.kebab_menu,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: "menuIcon",
            ),
            onPressed: () {},
          ),
        ],
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: "backButton",
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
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
                                      "${state.accountDetailsEntity.customerDetailsEntity?.name()}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayLarge
                                          ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 16,
                                              color: context.getColor(AppColor
                                                  .primary_shadow_black)),
                                    ),
                                    subtitle: Text('HPA: $hpaNumber',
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
                            const SizedBox(
                              height: Constants.kPadding24,
                            ),
                            AccountDetailsAccordionsWidget(
                              entity: state.accountDetailsEntity,
                            )
                          ],
                        ),
                      );
                    } else if (state is AccountDetailsLoadingState ||
                        state is AccountDetailsInitialState) {
                      return Positioned.fill(
                        child: Container(
                          height: double.infinity,
                          padding: const EdgeInsets.all(Constants.kSize24),
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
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
}
