import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../core/components/custom_loading_indicator.dart";
import "../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../core/extensions/collection_localization_extension.dart";
import "../../../../core/utils/common_utils.dart";
import "../../../widgets/performance_table_widget.dart";
import "../bloc/performance_details_bloc.dart";
import "../bloc/performance_details_event.dart";
import "../bloc/performance_details_state.dart";

class PerformanceDetailsScreen extends StatelessWidget {
  PerformanceDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          PerformanceDetailsScreenBloc()..add(PerformanceDetailsInitialEvent()),
      child: PerformanceDetailsScreenView(),
    );
  }
}

class PerformanceDetailsScreenView extends StatelessWidget {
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
                    child: PerformanceTableWidget(
                      totalContract: state.totalCount,
                      headerRows: state.headerRows ?? [],
                      bodyData: state.bodyData,
                    ),
                  ),
                ),
        );
      },
    );
  }
}
