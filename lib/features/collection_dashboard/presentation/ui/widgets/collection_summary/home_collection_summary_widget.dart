import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../header_title_widget.dart";
import "collection_toggle_button_widget.dart";
import "home_collection_activity_details_widget.dart";
import "home_collection_summary_item.dart";

class HomeCollectionSummaryWidget extends StatefulWidget {
  int groupValue = 0;
  HomeCollectionSummaryWidget();

  @override
  State<HomeCollectionSummaryWidget> createState() =>
      _HomeCollectionSummaryWidgetState();
}

class _HomeCollectionSummaryWidgetState
    extends State<HomeCollectionSummaryWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.only(
              top: Constants.kSize8, bottom: Constants.kSize12),
          child: HeaderTitleWidget(
            iconData: FOSIcons.assignment,
            title: context.collectionCommonLocalization.collectionSummary,
          ),
        ),
        Card(
          clipBehavior: Clip.antiAliasWithSaveLayer,
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Constants.kSize10),
          ),
          color: context.getColor(AppColor.primary_white),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.only(
                        right: Constants.kSize12, top: Constants.kSize8),
                   child: CollectionToggleButtonWidget(
                     onToggleSelectionCallback: (val){},
                     selectedToggle: [true,false],
                   ),
                  ),
                ],
              ),
              Container(
                height: MediaQuery.of(context).size.height * 0.07,
                margin: EdgeInsets.only(
                    left: Constants.kSize12,
                    top: Constants.kSize8,
                    right: Constants.kSize12),
                child: ListView.builder(
                  itemCount: 4,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return HomeCollectionSummaryItem(
                      title: "₹XX.XX L",
                      subTitle:
                          context.collectionCommonLocalization.totalCollections,
                    );
                  },
                ),
              ),
              const Divider(
                thickness: Constants.kSize1,
              ),
              HomeCollectionActivityDetailsWidget(),
            ],
          ),
        ),
      ],
    );
  }
}