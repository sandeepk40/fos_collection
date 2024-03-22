import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/chips/applications_chip_widget.dart";
import "package:dls/widgets/sticky_table/data_table_cell_widget.dart";
import "package:dls/widgets/sticky_table/header_row.dart";
import "package:dls/widgets/sticky_table/sticky_column.dart";
import "package:dls/widgets/sticky_table/sticky_row.dart";
import "package:dls/widgets/sticky_table/sticky_table_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/components/custom_loading_indicator.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/extensions/enum_extensions.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";


class PerformanceDetailsScreen extends StatelessWidget {
  PerformanceDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PerformanceDetailsScreenView();
  }
}

class PerformanceDetailsScreenView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          'Performance',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[
          kebabMenuButton(
              key: GlobalKey(),
              popList: [
                context.collectionCommonLocalization.raiseATicketText,
              ],
              onItemSelected: (onItemSelected) {
                switch (onItemSelected) {
                  case 0:
                    {
                      collectionGlobalNavigatorKey.currentState
                          ?.push(MaterialPageRoute(builder: (context) {
                        return RaiseATicketScreen();
                      }));
                    }
                }
              })
        ],
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel:
            context.collectionCommonLocalization.backButtonLabelText,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Center(
        child: Text('test'),
      )
    );
  }
}


