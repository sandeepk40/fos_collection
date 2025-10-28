import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../../../core/constants/app_colors.dart";
import "../../../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../accounts/allocated_accounts/allocated_accounts_constants.dart";

import "../../../../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "../../../../../../../common/cloud_telephony/widget/call_widget.dart";
import "../../../../../../../widgets/key_value_widget.dart";

class SmeAllocatedAccountCard extends StatelessWidget {
  const SmeAllocatedAccountCard({
    super.key,
    required this.accountName,
    required this.loanAccountNumber,
    required this.amount,
    this.currentDemand,
    required this.dDate,
    this.openingDPD,
    this.currentDPD,
    this.onTapCard,
    required this.contactNumberList,
  });

  final Function()? onTapCard;
  final String accountName;
  final String loanAccountNumber;
  final String amount;
  final String? currentDemand;
  final String dDate;
  final String? openingDPD;
  final String? currentDPD;
  final List<ContactNumberEntity> contactNumberList;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: AllocatedAccountsWidgetKeys.accountCardKey,
      onTap: onTapCard,
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.only(
                left: Constants.kPadding20,
                top: Constants.kPadding16,
                bottom: Constants.kPadding16),
            margin: const EdgeInsets.symmetric(
                horizontal: Constants.kPadding20,
                vertical: Constants.kPadding10),
            decoration: _getCardDecoration(context),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: Constants.kPadding48),
                    child: Text(
                      accountName,
                      style: AppFonts.georamaSemiBold14.copyWith(
                          color: context.getColor(AppColor.primary_dark_grey)),
                    ),
                  ),
                  const SizedBox(height: Constants.kPadding4),
                  KeyValueWidget(
                      "${context.collectionCommonLocalization.hpaText}: ",
                      loanAccountNumber),
                  const SizedBox(height: Constants.kPadding8),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          KeyValueWidget(
                              "${context.allocatedAccountLocalization.overdueDemandText} ",
                              amount.toString(),
                              isBold: true),
                          const SizedBox(height: Constants.kPadding4),
                          KeyValueWidget(
                              "${context.allocatedAccountLocalization.currentDemandText} ",
                              currentDemand.toString(),
                              isBold: true),
                          const SizedBox(height: Constants.kPadding4),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: Constants.kPadding8),
                  Container(
                      padding:
                          const EdgeInsets.only(right: Constants.kPadding20),
                      child: const _DividerLineWidget()),
                  const SizedBox(height: Constants.kPadding8),
                  Container(
                    padding: const EdgeInsets.only(right: Constants.kPadding20),
                    child: _BottomDueDateSection(
                        dDate: dDate,
                        openingDPD: openingDPD,
                        currentDPD: currentDPD),
                  ),
                ],
              ),
            ),
          ),
          CallWidget(
            contactNumberEntity: contactNumberList,
            hasLinkedLoan: false,
            hpaNumber: loanAccountNumber,
            isGlobalSearch: false,
            acceptanceAllocation: false,
            onTap: isCallOptionEnable()
                ? () {
                    context.read<CloudTelephonyBloc>().add(
                        DecideOnlineCallEvent(
                            contactNumberEntity: contactNumberList,
                            hpaNumber: loanAccountNumber));
                  }
                : null,
          ),
        ],
      ),
    );
  }

  bool isCallOptionEnable() {
    if (contactNumberList.isEmpty) {
      return false;
    }
    // if (isGlobalSearch == true) {
    //   return isAllocatedToMyReportee ?? false;
    // }
    return true;
  }

  ShapeDecoration _getCardDecoration(BuildContext context) {
    var borderColor = Colors.transparent;
    return ShapeDecoration(
      color: context.getColor(AppColor.primary_white),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            Constants.kBorderRadius10,
          ),
          side: BorderSide(color: borderColor)),
      shadows: const [
        BoxShadow(
          color: kShadowColor,
          blurRadius: Constants.kBorderRadius10,
        )
      ],
    );
  }
}

class _DividerLineWidget extends StatelessWidget {
  const _DividerLineWidget();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: AllocatedAccountsConstants.kDefaultValueOne.toDouble(),
      color: context.getColor(AppColor.primary_light_grey1),
    );
  }
}

class _KeyValueColumn extends StatelessWidget {
  const _KeyValueColumn(
      {required this.fieldKey, required this.fieldValue, this.fieldValue2});

  final String fieldValue;
  final String? fieldValue2;
  final String fieldKey;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          fieldKey,
          style: AppFonts.georamaRegular12,
        ),
        const SizedBox(height: Constants.kSize5),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              fieldValue,
              style: AppFonts.georamaSemiBold12,
            ),
            (fieldValue2?.isNotEmpty ?? false)
                ? Text(
                    "(${fieldValue2 ?? ""})",
                    style: AppFonts.georamaSemiBold12,
                  )
                : SizedBox(),
          ],
        )
      ],
    );
  }
}

class _BottomDueDateSection extends StatelessWidget {
  final String dDate;
  final String? openingDPD;
  final String? currentDPD;

  const _BottomDueDateSection({
    required this.dDate,
    this.openingDPD,
    this.currentDPD,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _KeyValueColumn(
            fieldKey: context.allocatedAccountLocalization.dueDateText,
            fieldValue: dDate),
        _KeyValueColumn(
          fieldKey: context.allocatedAccountLocalization.openingDPDText,
          fieldValue: openingDPD.toString(),
        ),
        _KeyValueColumn(
          fieldKey: context.allocatedAccountLocalization.currentDPDText,
          fieldValue: currentDPD.toString(),
        ),
      ],
    );
  }
}
