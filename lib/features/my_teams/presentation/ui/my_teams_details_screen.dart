import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/sticky_table/header_row.dart";
import "package:dls/widgets/sticky_table/sticky_column.dart";
import "package:dls/widgets/sticky_table/sticky_row.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../core/components/custom_loading_indicator.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/extensions/enum_extensions.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../collection_dashboard/domain/entities/collection_summary/collection_summary_activity_type.dart";
import "../../../widgets/collections_sticky_table/collections_sticky_table_widget.dart";
import "../../../widgets/collections_sticky_table/format_type_extensions.dart";
import "../bloc/my_teams_bloc.dart";
import "../bloc/my_teams_details_state.dart";
import "../bloc/my_teams_event.dart";

class MyTeamsDetailsScreen extends StatelessWidget {
  MyTeamsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyTeamsScreenBloc()..add(MyTeamsInitialEvent()),
      child: MyTeamsDetailsScreenView(),
    );
  }
}

class MyTeamsDetailsScreenView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MyTeamsScreenBloc, MyTeamsState>(
      listener: (context, state) {
        switch (state.status) {
          case MyTeamsStatus.failure:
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
              context.collectionCommonLocalization.myTeamsActivityTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            centerTitle: false,
            automaticallyImplyLeading: false,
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
          body: state.status == MyTeamsStatus.loading
              ? Center(child: CustomLoadingIndicator())
              : Center(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                        Constants.kPadding16, Constants.kPadding24, 0, 0),
                    //TODO - This data selection is temporary will be changed based on tab selected as per VB
                    child: CollectionsStickyTableWidget(
                      totalContract: state.data.myTeamsData.isNotEmpty
                          ? state.data.myTeamsData.first.activities.totalCount
                          : 0,
                      headers: state.data.myTeamsData.isNotEmpty
                          ? state.data.myTeamsData.first.activities.headerRows
                              .map((e) {
                              return HeaderRow(
                                  order: state.data.myTeamsData.first.activities
                                      .headerRows
                                      .indexOf(e),
                                  title: mapToSubTitle(
                                      context,
                                      enumFromString(
                                          CollectionSummaryActivityType.values,
                                          e.key ?? "",
                                          CollectionSummaryActivityType
                                              .undefined)),
                                  formatType:
                                      e.format.mapToTableHeaderFormatType());
                            }).toList()
                          : [],
                      bodyData: state.data.myTeamsData.isNotEmpty
                          ? state.data.myTeamsData.first.activities.dataEntries
                              .map((key, value) {
                              return MapEntry(
                                  StickyColumn(
                                      title:
                                          "${key.name}\n(${key.contractCount?.toInt()})" ??
                                              "-"),
                                  value.map((element) {
                                    return StickyRow(
                                        order: element.order, value: element);
                                  }).toList());
                            })
                          : {},
                    ),
                  ),
                ),
        );
      },
    );
  }

  String mapToSubTitle(
      BuildContext context, CollectionSummaryActivityType type) {
    switch (type) {
      case CollectionSummaryActivityType.customerContacted:
        return context.collectionCommonLocalization.noOfCustomersContacted;
      case CollectionSummaryActivityType.customerVisited:
        return context.collectionCommonLocalization.noOfVisits;
      case CollectionSummaryActivityType.receiptsIssued:
        return context.collectionCommonLocalization.noOfReceiptsIssued;
      case CollectionSummaryActivityType.ptpCount:
        return context.collectionCommonLocalization.noOfPTPsTaken;
      case CollectionSummaryActivityType.ptpDuevsBroken:
        return context.collectionCommonLocalization.noOfBrokenPTPvsDue;
      case CollectionSummaryActivityType.threePlusBrokenPtp:
        return context.collectionCommonLocalization.threePlusBrokenPtp;
      case CollectionSummaryActivityType.employeesLoggedIn:
        return context.collectionCommonLocalization.employeesLoggedIn;
      case CollectionSummaryActivityType.customersCannotPay:
        return context.collectionCommonLocalization.customersCannotPay;
      case CollectionSummaryActivityType.customersWillNotPay:
        return context.collectionCommonLocalization.customersWillNotPay;
      case CollectionSummaryActivityType.customersNonContactable:
        return context.collectionCommonLocalization.customersNonContactable;
      case CollectionSummaryActivityType.distance:
        return context.collectionCommonLocalization.distance;
      case CollectionSummaryActivityType.undefined:
        return context.collectionCommonLocalization.undefined;
    }
  }
}
