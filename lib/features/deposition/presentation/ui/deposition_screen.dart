import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:fos_collection/features/deposition/presentation/ui/components/deposition_screen_card_widget.dart";
import "../../../../core/extensions/enum_extensions.dart";
import "../../../../core/utils/common_utils.dart";
import "components/chip_filter_list_widget.dart";
import "../../../../core/collection_enums.dart";

import "../../../../core/constants/app_strings.dart";

class DepositionScreen extends StatelessWidget {
  const DepositionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          kDeposition,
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
            onPressed: () {
              //TODO: Kebab Menu refer COL-137 point 3
            },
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
      body: Padding(
        padding: const EdgeInsets.all(Constants.kPadding16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CustomChipFilterListWidget(
                onChipSelectionCallback: (val) {
                  //TODO: show list depending on payment mode (val)
                },
                defaultSelection: CommonUtils.getDepositionFilterChipType(
                    DepositionChipFilterType.cash),
                chipFilterOption: DepositionChipFilterType.values
                    .map((e) => e.name.capitalize())
                    .toList(),
              ),
            ),
            Expanded(
                flex: 9,
                child: ListView.builder(
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return DepositionScreenCardWidget();
                    }))
          ],
        ),
      ),
    );
  }
}
