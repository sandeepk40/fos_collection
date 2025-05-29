import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/chips/applications_chip_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/components/custom_loading_indicator.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/extensions/enum_extensions.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../bloc/roll_rate_bloc.dart";
import "../bloc/roll_rate_event.dart";
import "../bloc/roll_rate_state.dart";
import "widgets/roll_rate_table_widget.dart";

class RollRateScreen extends StatelessWidget {
  RollRateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RollRateScreenBloc()..add(RollRateInitialEvent()),
      child: RollRateScreenView(),
    );
  }
}

class RollRateScreenView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RollRateScreenBloc, RollRateState>(
      listener: (context, state) {
        switch (state.status) {
          case RollRateStatus.failure:
            CommonUtils.showSnackBar(state.errorMessage, context);
            break;
          default:
            break;
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBarFullScreenWidget(
            titleWidget: Text(
              context.collectionCommonLocalization.rollRateTitle,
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
                              ?.push(MaterialPageRoute(
                                settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
                                builder: (context) {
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
          body: state.status == RollRateStatus.loading
              ? Center(child: CustomLoadingIndicator())
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: Constants.kPadding16,
                          horizontal: Constants.kPadding8),
                      child: ApplicationChipWidget<dynamic>(
                        title: "",
                        isMandatory: false,
                        spacing: Constants.kPadding8,
                        options: state.filtersChipList ?? [],
                        chipLabelBuilder: (dynamic name) {
                          return name.toString().capitalize();
                        },
                        chipSuperScriptBuilder: (dynamic option) => null,
                        defaultSelection: state.selectedFilter,
                        onChipSelection: (dynamic filterText) {
                          context.read<RollRateScreenBloc>().add(
                              RollRateFilterTapEvent(
                                  filterText: filterText.toString()));
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: Constants.kPadding16,
                          top: Constants.kPadding16),
                      child: Text(
                        "${context.collectionCommonLocalization.totalNoOfContracts}: ${state.filteredData?.fold(
                              0,
                              (previousValue, element) =>
                                  previousValue + element.noOfContracts,
                            ) ?? 0}",
                        style: TextStyle(
                            fontSize: Constants.kSize14,
                            fontWeight: FontWeight.w600,
                            color: context.getColor(AppColor.primary_black)),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(Constants.kPadding16),
                      child: RollRateTableWidget(
                          tableData: state.filteredData ?? []),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
