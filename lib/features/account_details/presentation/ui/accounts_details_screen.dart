import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/widgets/nudge/blue_nudge.dart";
import "package:dls/widgets/nudge/nudge_view.dart";

import 'package:flutter/material.dart';
import "package:dls/widgets/appbar/appbar_widget.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/assets/app_asset.dart";
import "package:fos_collection/core/constants/app_colors.dart";

class AccountDetailsScreen extends StatelessWidget {
  const AccountDetailsScreen({Key? key}) : super(key: key);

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
                Container(
                  //  height: MediaQuery.of(context).size.height * 0.6,
                  padding: const EdgeInsets.all(Constants.kSize24),
                  child: Card(
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(Constants.kSize10),
                    ),
                    color: context.getColor(
                        AppColor.primary_white), // Set the card to transparent
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          tileColor: kLightGreyColor,
                          leading:
                              const CircleAvatar(child: Icon(Icons.person)),
                          title: Text(
                            "Balram Naidue",
                            style: Theme.of(context)
                                .textTheme
                                .displayLarge
                                ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                    color: context.getColor(
                                        AppColor.primary_shadow_black)),
                          ),
                          subtitle: Text("HPA: LOREM123456354",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                      color: context.getColor(
                                          AppColor.primary_shadow_black))),
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.2,
                          child: GridView.count(
                            shrinkWrap: true,
                            // Create a grid with 2 columns. If you change the scrollDirection to
                            // horizontal, this produces 2 rows.
                            crossAxisCount: 4,
                            crossAxisSpacing: 2.0,
                            mainAxisSpacing: 4.0,
                            // Generate 100 widgets that display their index in the List.
                            children: List.generate(8, (index) {
                              //TODO: add list of icon,isEnable,label
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    Icon(
                                      FOSIcons.phone_icon,
                                      color: context.getColor(
                                          AppColor.primary_shadow_black),
                                      size: Constants.kSize16,
                                      semanticLabel: "phoneIcon",
                                    ),
                                    const SizedBox(
                                      height: Constants.kSize8,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        "Call",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall,
                                      ),
                                    ), // <-- Text
                                  ],
                                ),
                              );
                            }),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(left: 16, right: 16),
                          child: ListTile(
                            leading: Icon(Icons.warning),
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
                          height: 16,
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
