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
import "../../../../core/components/no_data_found_widget.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/extensions/enum_extensions.dart";
import "../../../widgets/collections_sticky_table/collection_metric_entity.dart";
import "../../../widgets/collections_sticky_table/collections_sticky_table_widget.dart";
import "../../../widgets/collections_sticky_table/format_type_extensions.dart";
import "../../domain/entities/activity_list_metrics_type.dart";
import "../activities_list_constants.dart";
import "../bloc/activities_list_bloc.dart";

class ActivitiesListScreen extends StatelessWidget {
  ActivitiesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ActivitiesListBloc()..add(ActivitiesListInitialEvent()),
      child: ActivitiesListScreenView(),
    );
  }
}

class ActivitiesListScreenView extends StatelessWidget {
  const ActivitiesListScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: Key(kActivitiesListScaffold),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          ActivitiesListConstants.kHeader,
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
      body: BlocBuilder<ActivitiesListBloc, ActivitiesListState>(
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          switch (state.status) {
            case ActivitiesListStatus.failure:
              return NoDataFoundWidget(
                  title: context
                      .collectionCommonLocalization.facingSomeTechnicalIssue);
            case ActivitiesListStatus.initial || ActivitiesListStatus.loading:
              return CustomLoadingIndicator();
            case ActivitiesListStatus.success:
              if (state.activity?.dataEntries?.isEmpty ?? false) {
                return NoDataFoundWidget(
                    title: ActivitiesListConstants.kNoDataFound);
              }
              return Column(
                children: [
                  Expanded(
                      child: CollectionsStickyTableWidget(
                    isActivity: true,
                    totalContract: 0,
                    headers: state.activity?.headerRows.map((e) {
                          return HeaderRow(
                            order: state.activity?.headerRows.indexOf(e) ?? 0,
                            formatType: e.format.mapToTableHeaderFormatType(),
                            title: mapToCollectionsSummarySubTitle(
                                context,
                                enumFromString(
                                    ActivityListMetricsType.values,
                                    e.key ?? "",
                                    ActivityListMetricsType.undefined)),
                          );
                        }).toList() ??
                        [],
                    bodyData: state.activity?.dataEntries?.map((key, value) {
                          return MapEntry(
                              StickyColumn(title: "$key"),
                              value.map((element) {
                                return StickyRow(
                                    order: element.order, value: element);
                              }).toList());
                        }) ??
                        <StickyColumn,
                            List<StickyRow<CollectionsMetricEntity>>>{},
                    showTotalFooter: false,
                  )),
                ],
              );
            case ActivitiesListStatus.none:
              return Container();
          }
        },
      ),
    );
  }

  String mapToCollectionsSummarySubTitle(
      BuildContext context, ActivityListMetricsType type) {
    switch (type) {
      case ActivityListMetricsType.activity:
        return ActivitiesListConstants.kActivity;
      case ActivityListMetricsType.loanAccountNumber:
        return ActivitiesListConstants.kContractNumber;
      case ActivityListMetricsType.timestamp:
        return ActivitiesListConstants.kTimestamp;
      case ActivityListMetricsType.nextActionDate:
        return ActivitiesListConstants.kNextAction;
      case ActivityListMetricsType.undefined:
        return ActivitiesListConstants.undefined;
    }
  }
}
