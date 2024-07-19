import "package:collection/collection.dart";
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
import "../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../collection_dashboard/domain/entities/performance/performance_metric_entity.dart";
import "../../../common/master_config.dart";
import "../../../widgets/collections_sticky_table/collection_metric_entity.dart";
import "../../../widgets/collections_sticky_table/collections_sticky_table_widget.dart";
import "../../../widgets/collections_sticky_table/format_type_extensions.dart";
import "../bloc/performance_details_bloc.dart";
import "../bloc/performance_details_event.dart";
import "../bloc/performance_details_state.dart";

class PerformanceDetailsScreen extends StatelessWidget {
  List<PerformanceMetricEntity> performanceMetricList;
  PerformanceDetailsScreen({super.key, required this.performanceMetricList});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          PerformanceDetailsScreenBloc()..add(PerformanceDetailsInitialEvent()),
      child: PerformanceDetailsScreenView(
        performanceMetricList: performanceMetricList,
      ),
    );
  }
}

class PerformanceDetailsScreenView extends StatelessWidget {
  List<PerformanceMetricEntity> performanceMetricList;
  PerformanceDetailsScreenView(
      {super.key, required this.performanceMetricList});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PerformanceDetailsScreenBloc, PerformanceDetailsState>(
      listener: (context, state) {
        switch (state.status) {
          case PerformanceDetailsStatus.failure:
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
              context.collectionCommonLocalization.performance,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            centerTitle: false,
            automaticallyImplyLeading: false,
            leadingIcon: IconButton(
              icon: Icon(
                key: PerformanceDetailsWidgetKeys.performanceBackKey,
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
          body: state.status == PerformanceDetailsStatus.loading
              ? Center(child: CustomLoadingIndicator())
              : Center(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                        Constants.kPadding16, Constants.kPadding24, 0, 0),
                    child: CollectionsStickyTableWidget(
                      totalContract: state.totalCount,
                      headers: state.headerRows?.map((e) {
                            return HeaderRow(
                              order: state.headerRows!.indexOf(e),
                              title: e.value ?? "*",
                              formatType: e.format.mapToTableHeaderFormatType(),
                            );
                          }).toList() ??
                          [],
                      footerCalculation: (column, metricsData) {
                        var value = performanceMetricList.firstWhereOrNull(
                            (element) => element.title == column.title);
                        return value != null
                            ? CollectionsMetricEntity(
                                value: value.value,
                                type: value.type,
                                title: value.title,
                                order: value.order,
                                format: value.format)
                            : null;
                      },
                      bodyData: state.bodyData
                          .map((key, List<PerformanceMetricEntity> value) {
                        return MapEntry(
                            StickyColumn(
                                title:
                                    "${key.name}\n(${key.contractCount.toInt()})" ??
                                        "-"),
                            value.map((element) {
                              return StickyRow(
                                  order: element.order,
                                  value: CollectionsMetricEntity(
                                      value: element.value,
                                      type: element.type,
                                      title: element.title,
                                      order: element.order,
                                      format: element.format));
                            }).toList());
                      }),
                    ),
                  ),
                ),
        );
      },
    );
  }
}
