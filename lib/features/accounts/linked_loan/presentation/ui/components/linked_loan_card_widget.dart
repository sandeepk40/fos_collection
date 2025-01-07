import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/tags/offer_tag_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/app_colors.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../widgets/key_value_widget.dart";
import "../../../../account_details/domain/entities/account_details_entity.dart";
import "../../../../allocated_accounts/presentation/ui/components/risk_type_widget.dart";
import "../../../domain/entities/linked_loan_entity.dart";
import "../../bloc/linked_loan_bloc.dart";
import "alert_label_with_icon_widget.dart";

class LinkedLoanCardWidget extends StatelessWidget {
  final AccountDetailsEntity accountDetailsEntity;
  final LinkedLoanItemEntity linkedLoanItem;
  final Function(Offset, LinkedLoanItemEntity)? onInfoIconTap;
  final Function()? onTapLinkedLoanCard;
  final GlobalKey infoKey = GlobalKey();

  LinkedLoanCardWidget(
      {super.key,
      required this.linkedLoanItem,
      this.onInfoIconTap,
      required this.accountDetailsEntity,
      this.onTapLinkedLoanCard});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapLinkedLoanCard,
      child: Container(
        padding: const EdgeInsets.only(top: Constants.kPadding16),
        margin: const EdgeInsets.symmetric(
            horizontal: Constants.kPadding20, vertical: Constants.kPadding10),
        decoration: _getShadowDecoration(context),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: Constants.kSize20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Visibility(
                        visible: linkedLoanItem.contractStatusType !=
                            LinkedLoanContractStatus.standard,
                        child: RiskTypeWidget(
                          color: linkedLoanItem.contractStatusType ==
                                  LinkedLoanContractStatus.probableNPA
                              ? context
                                  .getColor(AppColor.secondary_orange_medium)
                              : context.getColor(AppColor.primary_red),
                          riskTypeEnum: RiskType.veryHighRisk,
                          title: linkedLoanItem.contractStatus ?? "",
                        ),
                      ),
                      Visibility(
                        visible: (linkedLoanItem.updatesCount ?? 0) > 0,
                        child: OfferTagWidget(
                          text:
                              "${context.allocatedAccountLocalization.update} (${linkedLoanItem.updatesCount})",
                          isLeftClip: true,
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: Constants.kPadding10),
                  KeyValueWidget(
                      "${context.allocatedAccountLocalization.businessLine}: ",
                      linkedLoanItem.lineOfBusiness ?? ""),
                  const SizedBox(height: Constants.kPadding4),
                  KeyValueWidget(
                      "${context.collectionCommonLocalization.hpaText}: ",
                      linkedLoanItem.hpaNo ?? ""),
                  Visibility(
                    visible: accountDetailsEntity.allocatedUser !=
                        linkedLoanItem.allocationUser,
                    child: Column(
                      children: [
                        const SizedBox(height: Constants.kPadding20),
                        Padding(
                          padding: EdgeInsets.only(right: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${context.allocatedAccountLocalization.executive}",
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                  Text(
                                    linkedLoanItem.executiveName ?? "",
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${context.allocatedAccountLocalization.contactNumber}",
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                  Text(
                                    linkedLoanItem.executiveContactNumber ?? "",
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                  ),
                                ],
                              ),
                              RawMaterialButton(
                                shape: const CircleBorder(),
                                fillColor:
                                    context.getColor(AppColor.primary_white),
                                constraints: const BoxConstraints.tightFor(
                                  width: Constants.kSize36,
                                  height: Constants.kSize36,
                                ),
                                child: Icon(
                                  FOSIcons.phone_icon,
                                  color:
                                      context.getColor(AppColor.secondary_blue),
                                  size: Constants.kSize18,
                                ),
                                onPressed: () {
                                  if (linkedLoanItem
                                          .executiveContactNumber?.isNotEmpty ??
                                      false) {
                                    context.read<LinkedLoanBloc>().add(
                                          OnExecutiveCallTapEvent(linkedLoanItem
                                                  .executiveContactNumber ??
                                              ""),
                                        );
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Constants.kPadding8),
                  Visibility(
                    visible:
                        ((linkedLoanItem.dispositionAlert?.disposition
                                    ?.isNotEmpty ??
                                false) ||
                            (linkedLoanItem.nonDispositionAlert?.paymentDate
                                    ?.isNotEmpty ??
                                false) ||
                            (linkedLoanItem.nonDispositionAlert
                                    ?.repossessionDate?.isNotEmpty ??
                                false) ||
                            (linkedLoanItem
                                    .nonDispositionAlert?.legalInitiated ??
                                false)),
                    child: Padding(
                      padding: EdgeInsets.only(right: 20),
                      child: Divider(
                          thickness: Constants.kSize1,
                          color:
                              context.getColor(AppColor.primary_light_grey1)),
                    ),
                  ),
                  Visibility(
                    visible: linkedLoanItem
                            .dispositionAlert?.disposition?.isNotEmpty ??
                        false,
                    child: Column(
                      children: [
                        const SizedBox(height: Constants.kPadding20),
                        Row(
                          children: [
                            GestureDetector(
                              key: Key(kInfoKeyGesture),
                              onTap: () {
                                onInfoIconTap?.call(getOffset(context, infoKey),
                                    linkedLoanItem);
                              },
                              child: Icon(
                                key: infoKey,
                                Icons.info_outlined,
                                color: context
                                    .getColor(AppColor.secondary_dark_blue),
                                size: Constants.kSize20,
                              ),
                            ),
                            SizedBox(width: Constants.kPadding4),
                            Text(
                              linkedLoanItem.dispositionAlert?.subDisposition ??
                                  "",
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium
                                  ?.copyWith(
                                      color: context.getColor(
                                          AppColor.secondary_dark_blue)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Constants.kPadding10),
                  Visibility(
                    visible: linkedLoanItem.nonDispositionAlert != null,
                    child: Column(
                      children: [
                        if (linkedLoanItem
                                .nonDispositionAlert?.paymentDate?.isNotEmpty ??
                            false)
                          AlertLabelWithIconWidget(
                            alertText: context.allocatedAccountLocalization
                                .alertTextAmountReceived(
                                    linkedLoanItem
                                            .nonDispositionAlert?.paymentAmount
                                            ?.toInt() ??
                                        0,
                                    linkedLoanItem
                                            .nonDispositionAlert?.paymentDate ??
                                        ""),
                          ),
                        if (linkedLoanItem.nonDispositionAlert?.repossessionDate
                                ?.isNotEmpty ??
                            false)
                          AlertLabelWithIconWidget(
                            alertText: context.allocatedAccountLocalization
                                .alertTextRepossessionDone(linkedLoanItem
                                        .nonDispositionAlert
                                        ?.repossessionDate ??
                                    ""),
                          ),
                        if (linkedLoanItem
                                .nonDispositionAlert?.legalInitiated ??
                            false)
                          AlertLabelWithIconWidget(
                            alertText: context.allocatedAccountLocalization
                                .alertTextLegalInitiated(linkedLoanItem
                                        .nonDispositionAlert
                                        ?.legalInitiatedDate ??
                                    ""),
                          ),
                        if ((linkedLoanItem.nonDispositionAlert?.paymentDate
                                    ?.isNotEmpty ??
                                false) ||
                            (linkedLoanItem.nonDispositionAlert
                                    ?.repossessionDate?.isNotEmpty ??
                                false) ||
                            (linkedLoanItem
                                    .nonDispositionAlert?.legalInitiated ??
                                false))
                          const SizedBox(height: Constants.kPadding10),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Offset getOffset(BuildContext context, GlobalKey infoIcon) {
    final RenderBox targetRenderBox =
        infoIcon.currentContext!.findRenderObject() as RenderBox;
    return targetRenderBox.localToGlobal(Offset.zero);
  }

  ShapeDecoration _getShadowDecoration(BuildContext context) {
    return ShapeDecoration(
      color: context.getColor(AppColor.primary_white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          Constants.kBorderRadius10,
        ),
      ),
      shadows: const [
        BoxShadow(
          color: kShadowColor,
          blurRadius: Constants.kBorderRadius10,
        )
      ],
    );
  }
}
