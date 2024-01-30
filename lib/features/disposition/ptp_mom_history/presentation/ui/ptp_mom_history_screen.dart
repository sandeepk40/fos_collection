import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:dls/widgets/chips/applications_chip_widget.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/components/search_widget_component.dart";
import "../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../deposition/common/components/chip_filter_list_widget.dart";
import "../bloc/ptp_mom_history_bloc.dart";
import "components/ptp_mom_history_card_widget.dart";
import "ptp_mom_history_actions.dart";

class PtpMomHistoryScreen extends StatelessWidget {
  final PtpMomHistoryActions? ptpMomHistoryActions;

  const PtpMomHistoryScreen({Key? key, this.ptpMomHistoryActions});

  @override
  Widget build(BuildContext context) {
    return PtpMomHistoryView(
      ptpMomHistoryActions: ptpMomHistoryActions ?? PtpMomHistoryActions(),
    );
  }
}

class PtpMomHistoryView extends StatelessWidget {
  final PtpMomHistoryActions? ptpMomHistoryActions;
  PtpMomHistoryFilterType? selectedFilter;

  PtpMomHistoryView({Key? key, this.ptpMomHistoryActions}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: PtpMomHistoryWidgetKeys.scaffold,
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Padding(
          padding: const EdgeInsets.only(left: Constants.kPadding16),
          child: Text(
            context.dispositionAndDepositionLocalization.ptpMomHistory,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
          ),
          onPressed: () {
            ptpMomHistoryActions?.onBackButtonTap();
          },
        ),
        trailingIcons: <Widget>[
          kebabMenuButton(
              key: GlobalKey(),
              popList: [
                context.collectionCommonLocalization.helpdeskText,
              ],
              onItemSelected: (value) {
                switch (value) {
                  case 0:
                    ptpMomHistoryActions?.onTapRaiseTicketScreen();
                    break;
                }
              })
        ],
      ),
      body: BlocConsumer<PtpMomHistoryBloc, PtpMomHistoryDataState>(
        listener: (context, state) {
          if (state.ptpMomHistoryStatus ==
              PtpMomHistoryStatus.ptpMomHistoryFailure) {
            context.showSnackBarView(key: PtpMomHistoryWidgetKeys.failureSnakbar,state.errorMessage ??
                context.collectionCommonLocalization.failureText);
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SearchWidgetComponent(
                    key: PtpMomHistoryWidgetKeys.searchWidget,
                    onClickSearchIcon: (value) {
                      ptpMomHistoryActions?.onTapSearchHpa(context,
                          hpaNumber: value ?? "");
                    },
                    isDisableSearch: state.isSearched ? false : true,
                    hpaNumber: state.hpaNumber,
                    label: context.collectionCommonLocalization.hpaText,
                    hint: context
                        .dispositionAndDepositionLocalization.selectHPAText,
                    isOutLinedSearchBox: true,
                  ),
                  if (state.ptpMomHistoryStatus ==
                      PtpMomHistoryStatus.ptpMomHistoryNotfound) ...[
                    Expanded(child: NoDataFoundWidget())
                  ],
                  if (state.ptpMomHistoryStatus ==
                      PtpMomHistoryStatus.ptpMomHistorySuccess) ...[
                    Padding(
                      padding: const EdgeInsets.only(
                          top: Constants.kPadding20,
                          bottom: Constants.kPadding20,
                          left: Constants.kPadding8,
                          right: Constants.kPadding8),
                      child: ApplicationChipWidget<PtpMomHistoryFilterType>(
                        key: PtpMomHistoryWidgetKeys.chipList,
                        title: "",
                        isMandatory: false,
                        spacing: Constants.kPadding8,
                        options: PtpMomHistoryFilterType.values,
                        chipLabelBuilder: (PtpMomHistoryFilterType option) {
                          return option == PtpMomHistoryFilterType.ptpHistory
                              ? context.dispositionAndDepositionLocalization
                                  .ptpHistory
                              : context
                                  .dispositionAndDepositionLocalization.allMom;
                        },
                        chipSuperScriptBuilder:
                            (PtpMomHistoryFilterType option) => null,
                        defaultSelection: selectedFilter ??
                            PtpMomHistoryFilterType.ptpHistory,
                        onChipSelection: (PtpMomHistoryFilterType? val) {
                          selectedFilter = val;
                          ptpMomHistoryActions?.onTapPtpMomHistoryFilter(
                              context,
                              selectedFilter ??
                                  PtpMomHistoryFilterType.ptpHistory);
                        },
                      ),
                    ),
                    Expanded(
                        child: ListView.builder(
                      key: PtpMomHistoryWidgetKeys.listRecord,
                      itemCount:
                          state.ptpMomHistoryDataEntity?.ptpMomHistory.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(
                              left: Constants.kPadding20,
                              right: Constants.kPadding20,
                              bottom: Constants.kPadding20),
                          child: PtpMomHistoryCardWidget(
                              index: index,
                              onTapCard: (index) {},
                              ptpMomHistoryEntity: state
                                  .ptpMomHistoryDataEntity!
                                  .ptpMomHistory[index]),
                        );
                      },
                    ))
                  ]
                ],
              ),
              if (state.ptpMomHistoryStatus == PtpMomHistoryStatus.loading)
                Container(
                  padding: const EdgeInsets.only(bottom: kToolbarHeight),
                  key: ValueKey("k_showLoader_ImageViewWidget"),
                  color: Colors.transparent,
                  child: Center(
                    child: CustomLoadingIndicator(),
                  ),
                )
            ],
          );
        },
      ),
    );
  }
}
