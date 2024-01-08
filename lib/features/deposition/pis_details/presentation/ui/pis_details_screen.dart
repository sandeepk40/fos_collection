import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_asset_context_extension.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/components/custom_loading_indicator.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/extensions/context_extensions.dart";
import "../../../../../core/extensions/enum_extensions.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "../../../bank_branch_deposition/presentation/ui/bank_branch_deposition_screen.dart";
import "../../../common/components/deposition_card_widget.dart";
import "../../../view_pay_in_slip/domain/entities/view_pay_in_slip_entity.dart";
import "../bloc/pis_details_bloc.dart";
import "../bloc/pis_details_state.dart";

class PISDetailsScreen extends StatelessWidget {
  final ViewPayInSlipEntity viewPayInSlipEntity;
  const PISDetailsScreen({super.key, required this.viewPayInSlipEntity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const ValueKey("k_pay_in_slip_details"),
      resizeToAvoidBottomInset: true,
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          kPayInSlipDetail,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: "backButton",
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: BlocConsumer<PISDetailsBloc, PISDetailsState>(
        listener: (context, state) {
          if (state.pisDetailsState == PISDetailsStatus.failure) {
            context.showSnackBarView(state.errorMessage ??  context.collectionCommonLocalization.failureText);
          }
        },
        buildWhen: (preState, currentState) {
          return currentState.pisDetailsState == PISDetailsStatus.success;
        },
        builder: (context, state) {
          if (state.pisDetailsState == PISDetailsStatus.success) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(Constants.kSize16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: context.getColor(AppColor.primary_white),
                      borderRadius: BorderRadius.circular(Constants.kSize10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.13),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: Offset(0, 0),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(Constants.kSize16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "#${state.pisDetailsEntity?.payInSlipNo}",
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(color: AppColors.primaryShadowBlack),
                        ),
                        const SizedBox(height: Constants.kSize4),
                        Row(
                          children: [
                            Text("$kStatus: ",
                                style: Theme.of(context).textTheme.titleSmall),
                            Text(
                              "${state.pisDetailsEntity?.status?.capitalizeWithLowercase()}",
                              style: Theme.of(context)
                                  .textTheme
                                  .displayMedium
                                  ?.copyWith(
                                      color: viewPayInSlipEntity.statusColor),
                            ),
                            Spacer(),
                            Text("${state.pisDetailsEntity?.pisCreationDate}",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(fontSize: 10)),
                          ],
                        ),
                        const SizedBox(height: Constants.kSize4),
                        Row(
                          children: [
                            Text("$kTotalAmount: ",
                                style: Theme.of(context).textTheme.titleSmall),
                            Text(
                                "${CommonUtils.formatAmountWithCommas(state.pisDetailsEntity?.totalAmount ?? 0)}",
                                style: Theme.of(context).textTheme.titleSmall),
                          ],
                        ),
                        const SizedBox(height: Constants.kSize4),
                        Row(
                          children: [
                            Text("$kMode: ",
                                style: Theme.of(context).textTheme.titleSmall),
                            Text("${state.pisDetailsEntity?.paymentMode}",
                                style: Theme.of(context).textTheme.titleSmall),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Divider(
                              thickness: 1, color: AppColors.primaryLightGrey1),
                        ),
                        if (state.pisDetailsEntity?.status?.toLowerCase() !=
                            ViewPayInSlipType.created.name.toLowerCase()) ...[
                          Text(
                            "$kPlaceOfDeposit",
                            style: Theme.of(context).textTheme.displayMedium,
                          ),
                          const SizedBox(height: Constants.kSize4),
                          Text(
                            "$kBank: ${state.pisDetailsEntity?.placeOfDeposit}",
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: Constants.kSize20),
                          Container(
                              decoration: BoxDecoration(
                                color: context.getColor(AppColor.primary_white),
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
                              padding: const EdgeInsets.symmetric(
                                  vertical: Constants.kSize10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: Constants.kSize10,
                                        right: Constants.kSize6),
                                    child: Row(children: [
                                      RichText(
                                        text: TextSpan(
                                          text: kAcknowledgmentSlip,
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w600),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: kStar,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelMedium
                                                  ?.copyWith(
                                                    fontWeight: FontWeight.w700,
                                                    color: context.getColor(
                                                        AppColor
                                                            .dark_error_red),
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(width: Constants.kSize6),
                                      Icon(
                                        color: context
                                            .getColor(AppColor.secondary_blue),
                                        FOSIcons.info_blue,
                                        size: Constants.kPadding26,
                                      ),
                                      Spacer(),
                                      kebabMenuButton(
                                          key: GlobalKey(),
                                          popList: [],
                                          onItemSelected: (value) {}),
                                    ]),
                                  ),
                                  Container(
                                    width: double.infinity,
                                    height: Constants.kSize128,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: state.pisDetailsEntity?.imgSlip !=
                                                  null &&
                                              state.pisDetailsEntity!.imgSlip!
                                                  .isNotEmpty
                                          ? Image.memory(
                                              CommonUtils.convertBase64ToImage(
                                                  state.pisDetailsEntity
                                                          ?.imgSlip ??
                                                      ""),
                                              width: double.infinity,
                                              height: double.infinity,
                                              fit: BoxFit.cover,
                                            )
                                          : Image.asset(
                                              context.getAsset(
                                                  AppAsset.no_data_found_img),
                                              package: "dls",
                                            ),
                                    ),
                                  ),
                                  const SizedBox(height: Constants.kSize15),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: Constants.kSize12),
                                    child: Text(
                                        "${state.pisDetailsEntity?.imgSlipName}.png",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall),
                                  ),
                                ],
                              )),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: Constants.kSize8),
                            child: Divider(
                                thickness: 1,
                                color: AppColors.primaryLightGrey1),
                          ),
                        ],
                        Text(
                          "$kReceipts (${state.pisDetailsEntity?.receiptDataEntity?.length})",
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        const SizedBox(height: Constants.kSize20),
                        ListView.separated(
                          itemCount: state.pisDetailsEntity?.receiptDataEntity
                                  ?.length ??
                              0,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, int index) {
                            return DepositionCardWidget(
                              receiptDataEntity: state
                                  .pisDetailsEntity?.receiptDataEntity?[index],
                            );
                          },
                          separatorBuilder: (context, int index) {
                            return const SizedBox(height: Constants.kSize20);
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: Constants.kSize16,
                  ),
                  if (state.pisDetailsEntity?.status?.toLowerCase() ==
                      ViewPayInSlipType.created.name.toLowerCase())
                    FilledButtonWidget(
                      title: kDepositPayInSlip,
                      width: Constants.kSize150,
                      onButtonPress: () {
                        if (state.pisDetailsEntity != null) {
                          collectionGlobalNavigatorKey.currentState
                              ?.push(MaterialPageRoute(builder: (context) {
                            return BankBranchDepositionScreen(
                              bankBranchDepositionEntity:
                                  BankBranchDepositionEntity(
                                      payInSlipNo: state
                                              .pisDetailsEntity?.payInSlipNo ??
                                          "",
                                      paymentMode:
                                          state.pisDetailsEntity?.paymentMode ??
                                              "",
                                      totalNoOfReceipts: state.pisDetailsEntity
                                              ?.receiptDataEntity?.length ??
                                          0,
                                      payInSlipAmount:
                                          state.pisDetailsEntity?.totalAmount ??
                                              0.0,
                                      receiptDetails: state.pisDetailsEntity
                                              ?.receiptDataEntity ??
                                          []),
                            );
                          }));
                        }
                      },
                    ),
                ],
              ),
            );
          } else if (state.pisDetailsState == PISDetailsStatus.initial) {
            return CustomLoadingIndicator();
          } else {
            return Center(
              child: Text(
                context.collectionCommonLocalization.failureText,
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
