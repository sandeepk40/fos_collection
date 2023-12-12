import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:intl/intl.dart";
import "../../../../core/components/custom_loading_indicator.dart";
import "../../../../core/components/no_data_found_widget.dart";
import "../../../../core/extensions/context_extensions.dart";
import "../../data/model/create_pay_in_slip_request_model.dart";
import "../../domain/entities/deposition_unbatched_payment_entity.dart";
import "../bloc/deposition_bloc.dart";
import "components/deposition_screen_card_widget.dart";
import "../../../../core/extensions/enum_extensions.dart";
import "../../../../core/utils/common_utils.dart";
import "components/chip_filter_list_widget.dart";
import "../../../../core/collection_enums.dart";

import "../../../../core/constants/app_strings.dart";

class DepositionScreen extends StatelessWidget {
  final Function(int) onToggleButtonTapped;

  const DepositionScreen({Key? key, required this.onToggleButtonTapped})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    UnBatchedPaymentTypeEntity? unBatchedPaymentListEntity;

    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Padding(
          padding: const EdgeInsets.only(left: Constants.kPadding16),
          child: Text(
            kDeposition,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[
          kebabMenuButton(
              key: GlobalKey(),
              popList: [kViewAllPayInSlips, kHelpdesk],
              onItemSelected: (value) {
                //TODO: redirect to page according to item
              })
        ],
      ),
      body: BlocConsumer<DepositionBloc, DepositionState>(
        listener: (context, state) {
          if (state is DepositionFailedState) {
            context.showSnackBarView(state.errorMessage);
          }
        },
        builder: (context, state) {
          if (state is DepositionCompletedState) {
            unBatchedPaymentListEntity = state.depositionUnBatchedPaymentEntity
                ?.getUnBatchedPaymentTypeEntityByType(state
                        .depositionUnBatchedPaymentEntity?.selectedFilterType ??
                    DepositionChipFilterType.cash);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(
                        top: Constants.kPadding16,
                        left: Constants.kPadding8,
                        right: Constants.kPadding8),
                    child: CustomChipFilterListWidget(
                      onChipSelectionCallback: (val) {
                        BlocProvider.of<DepositionBloc>(context).add(
                          OnTapDepositionChipFilterTypeEvent(
                            depositionChipFilterType:
                                CommonUtils.getDepositionFilterChipType(val),
                          ),
                        );
                      },
                      defaultSelection: kCash,
                      chipFilterOption: DepositionChipFilterType.values
                          .map((e) => e.name.capitalize())
                          .toList(),
                    ),
                  ),
                ),
                if (unBatchedPaymentListEntity != null &&
                    unBatchedPaymentListEntity?.totalReceipts != null &&
                    unBatchedPaymentListEntity?.totalAmount != null &&
                    (unBatchedPaymentListEntity?.paymentTypeList != null ||
                        unBatchedPaymentListEntity!
                            .paymentTypeList!.isNotEmpty))
                  Expanded(
                    flex: 8,
                    child: ListView.builder(
                      itemCount:
                          unBatchedPaymentListEntity?.paymentTypeList?.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(
                              left: Constants.kPadding16,
                              right: Constants.kPadding16,
                              bottom: Constants.kPadding16),
                          child: DepositionScreenCardWidget(
                              receiptDataEntity: unBatchedPaymentListEntity
                                  ?.paymentTypeList?[index]),
                        );
                      },
                    ),
                  ),
                unBatchedPaymentListEntity != null &&
                        unBatchedPaymentListEntity?.totalReceipts != null &&
                        unBatchedPaymentListEntity?.totalAmount != null &&
                        (unBatchedPaymentListEntity?.paymentTypeList != null ||
                            unBatchedPaymentListEntity!
                                .paymentTypeList!.isNotEmpty)
                    ? Expanded(
                        child: Container(
                          padding: EdgeInsets.all(Constants.kPadding16),
                          decoration: BoxDecoration(
                            color: context
                                .getColor(AppColor.secondary_light_blue2),
                            borderRadius:
                                BorderRadius.circular(Constants.kSize10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.13),
                                spreadRadius: 2,
                                blurRadius: 5,
                                offset: Offset(0, 0),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${unBatchedPaymentListEntity?.totalAmount}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayLarge!
                                        .copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  Text(
                                    "$kTotalReceipts ${unBatchedPaymentListEntity?.totalReceipts}",
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                              FilledButtonWidget(
                                title: kConfirm,
                                width: Constants.kSize150,
                                onButtonPress: () {
                                  //TODO: confirm api call event
                                  List<int> paymentCollectionsIdList = [];
                                  unBatchedPaymentListEntity?.paymentTypeList
                                      ?.map((e) => paymentCollectionsIdList
                                          .add(e.receiptNo ?? 0));

                                  BlocProvider.of<DepositionBloc>(context).add(
                                    ConfirmDepositionUnBatchedPaymentsEvent(
                                        createPayInSlipRequestModel:
                                            CreatePayInSlipRequestModel(
                                                paymentMode: state
                                                        .depositionUnBatchedPaymentEntity
                                                        ?.selectedFilterType
                                                        ?.name
                                                        .toLowerCase() ??
                                                    "",
                                                paymentCollectionsIds:
                                                    paymentCollectionsIdList)),
                                  );
                                  //TODO: update code after integrating actual api
                                  if (state
                                      is CreatedPayInSlipCompletedSlipState) {

                                    if (kDebugMode) {
                                      print("******"); //TODO:
                                    }
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      )
                    : Expanded(flex: 5, child: NoDataFoundWidget())
              ],
            );
          } else if (state is DepositionLoadingState ||
              state is DepositionInitialState ||
              state is CreatedPayInSlipLoadingState) {
            return CustomLoadingIndicator();
          } else {
            return Center(
              child: Text(
                kFailedText,
                style: TextStyle(
                    color: context.getColor(
                      AppColor.primary_disabled_grey,
                    ),
                    fontSize: Constants.kSize16),
              ),
            );
          }
        },
      ),
    );
  }
}
