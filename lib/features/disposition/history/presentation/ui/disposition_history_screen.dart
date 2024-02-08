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
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../disposition_widget_keys.dart";
import "../bloc/disposition_history_bloc.dart";
import "components/disposition_history_card_widget.dart";
import "disposition_history_actions.dart";

class DispositionHistoryScreen extends StatelessWidget {
  final DispositionHistoryActions? dispositionHistoryActions;

  const DispositionHistoryScreen({Key? key, this.dispositionHistoryActions});

  @override
  Widget build(BuildContext context) {
    return PtpMomHistoryView(
      dispositionHistoryActions:
          dispositionHistoryActions ?? DispositionHistoryActions(),
    );
  }
}

class PtpMomHistoryView extends StatelessWidget {
  final DispositionHistoryActions? dispositionHistoryActions;
  DispositionHistoryFilterType? selectedFilter;

  PtpMomHistoryView({Key? key, this.dispositionHistoryActions})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: DispositionHistoryWidgetKeys.scaffold,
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
            dispositionHistoryActions?.onBackButtonTap();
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
                    dispositionHistoryActions?.onTapRaiseTicketScreen();
                    break;
                }
              })
        ],
      ),
      body: BlocConsumer<DispositionHistoryBloc, DispositionHistoryDataState>(
        listener: (context, state) {
          if (state.dispositionHistoryStatus ==
              DispositionHistoryStatus.dispositionHistoryFailure) {
            context.showSnackBarView(
                key: DispositionHistoryWidgetKeys.failureSnakbar,
                state.errorMessage ??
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
                    key: DispositionHistoryWidgetKeys.searchWidget,
                    onClickSearchIcon: (value) {
                      dispositionHistoryActions?.onTapSearchHpa(context,
                          hpaNumber: value ?? "");
                    },
                    isDisableSearch: state.isSearched ? false : true,
                    hpaNumber: state.hpaNumber,
                    label: context.collectionCommonLocalization.hpaText,
                    hint: context
                        .dispositionAndDepositionLocalization.selectHPAText,
                    isOutLinedSearchBox: true,
                  ),
                  if (state.dispositionHistoryStatus ==
                      DispositionHistoryStatus.dispositionHistoryNotfound) ...[
                    Expanded(child: NoDataFoundWidget())
                  ],
                  if (state.dispositionHistoryStatus ==
                          DispositionHistoryStatus.dispositionHistorySuccess ||
                      state.dispositionHistoryStatus ==
                          DispositionHistoryStatus.allMomHistorySuccess) ...[
                    Padding(
                      padding: const EdgeInsets.only(
                          top: Constants.kPadding20,
                          bottom: Constants.kPadding20,
                          left: Constants.kPadding8,
                          right: Constants.kPadding8),
                      child:
                          ApplicationChipWidget<DispositionHistoryFilterType>(
                        key: DispositionHistoryWidgetKeys.chipList,
                        title: "",
                        isMandatory: false,
                        spacing: Constants.kPadding8,
                        options: DispositionHistoryFilterType.values,
                        chipLabelBuilder:
                            (DispositionHistoryFilterType option) {
                          return option ==
                                  DispositionHistoryFilterType.ptpHistory
                              ? context.dispositionAndDepositionLocalization
                                  .ptpHistory
                              : context
                                  .dispositionAndDepositionLocalization.allMom;
                        },
                        chipSuperScriptBuilder:
                            (DispositionHistoryFilterType option) => null,
                        defaultSelection: selectedFilter ??
                            DispositionHistoryFilterType.ptpHistory,
                        onChipSelection: (DispositionHistoryFilterType? val) {
                          selectedFilter = val;
                          dispositionHistoryActions?.onTapPtpMomHistoryFilter(
                              context,
                              selectedFilter ??
                                  DispositionHistoryFilterType.ptpHistory);
                        },
                      ),
                    ),
                    Expanded(
                        child: ListView.builder(
                      key: DispositionHistoryWidgetKeys.listRecord,
                      itemCount: state.dispositionHistoryEntity?.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(
                              left: Constants.kPadding20,
                              right: Constants.kPadding20,
                              bottom: Constants.kPadding20),
                          child: DispositionHistoryCardWidget(
                              index: index,
                              onTapCard: (index) {
                                dispositionHistoryActions
                                    ?.onTapPtpMomHistoryCard(
                                        context,
                                        state.hpaNumber,
                                        state.dispositionHistoryEntity![index]
                                            .referenceNumber);
                              },
                              ptpMomHistoryEntity:
                                  state.dispositionHistoryEntity![index]),
                        );
                      },
                    ))
                  ]
                ],
              ),
              if (state.dispositionHistoryStatus ==
                  DispositionHistoryStatus.loading)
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
