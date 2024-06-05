import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/components/no_data_found_widget.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../disposition_widget_keys.dart";
import "../bloc/disposition_history_details_bloc.dart";
import "components/disposition_history_details.dart";
import "disposition_history_details_actions.dart";

class DispositionHistoryDetailsScreen extends StatelessWidget {
  final DispositionHistoryDetailsActions? dispositionHistoryDetailsActions;

  const DispositionHistoryDetailsScreen(
      {Key? key, this.dispositionHistoryDetailsActions});

  @override
  Widget build(BuildContext context) {
    return DispositionHistoryView(
      dispositionHistoryDetailsActions: dispositionHistoryDetailsActions ??
          DispositionHistoryDetailsActions(),
    );
  }
}

class DispositionHistoryView extends StatelessWidget {
  final DispositionHistoryDetailsActions? dispositionHistoryDetailsActions;

  DispositionHistoryView({this.dispositionHistoryDetailsActions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: DispositionHistoryDetailsWidgetKeys.scaffold,
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Padding(
          padding: const EdgeInsets.only(left: Constants.kPadding16),
          child: Text(
            context.dispositionAndDepositionLocalization.ptpMomDetail,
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
            dispositionHistoryDetailsActions?.onBackButtonTap();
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
                    dispositionHistoryDetailsActions?.onTapRaiseTicketScreen();
                    break;
                }
              })
        ],
      ),
      body: BlocConsumer<DispositionHistoryDetailsBloc,
          DispositionHistoryDetailsDataState>(
        listener: (context, state) {
          if ((state.errorMessage ?? "").isNotEmpty) {
            context.showSnackBarView(
                key: DispositionHistoryDetailsWidgetKeys.snackbar,
                state.errorMessage ??
                    context.collectionCommonLocalization.failureText);
          }
          if (state.attachmentData != null &&
              state.attachmentData!.isNotEmpty &&
              state.ptpMomHistoryDetailsStatus ==
                  DispositionHistoryDetailsStatus.ptpMomHistoryDetailsSuccess) {
            dispositionHistoryDetailsActions?.openAttachmentScreenView(
                state.fileType ?? FileType.image,
                state.attachmentData ?? "",
                state.fileName ?? "");
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              if (state.ptpMomHistoryDetailsStatus ==
                  DispositionHistoryDetailsStatus
                      .ptpMomHistoryDetailsFailure) ...[
                Column(
                  children: [
                    Expanded(
                        key: DispositionHistoryDetailsWidgetKeys.noDataFound,
                        child: NoDataFoundWidget()),
                  ],
                )
              ],
              if (state.ptpMomHistoryDetailsStatus ==
                  DispositionHistoryDetailsStatus
                      .ptpMomHistoryDetailsSuccess) ...[
                DispositionHistoryDetails(
                    ptpMomHistoryDetailsEntity:
                        state.ptpMomHistoryDetailsEntity!)
              ],
              if (state.ptpMomHistoryDetailsStatus ==
                      DispositionHistoryDetailsStatus.loading ||
                  (state.showLoader ?? false))
                Container(
                  padding: const EdgeInsets.only(bottom: kToolbarHeight),
                  key: DispositionHistoryDetailsWidgetKeys.loader,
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
