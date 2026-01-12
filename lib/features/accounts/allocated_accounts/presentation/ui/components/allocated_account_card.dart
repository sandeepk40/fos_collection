import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/components/banner_widget.dart";
import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/allocated_accounts_widget_keys.dart";
import "../../../../../../core/constants/app_colors.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_route.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "../../../../../common/cloud_telephony/widget/call_widget.dart";
import "../../../../../nach/nach_constants.dart";
import "../../../../../nach/presentation/ui/select_bank_account_screen.dart";
import "../../../../../widgets/key_value_widget.dart";
import "../../../../account_details/domain/entities/account_details_alert_entity.dart";
import "../../../../account_details/presentation/ui/components/customer_card_alert_list_item_alert_widget.dart";
import "../../../allocated_accounts_constants.dart";
import "risk_type_widget.dart";

class AllocatedAccountCard extends StatelessWidget {
  const AllocatedAccountCard(
      {super.key,
      required this.accountName,
      required this.loanAccountNumber,
      required this.amount,
      this.penalCharges,
      this.currentDemand,
      this.riskType,
      required this.dDate,
      required this.ccReferred,
      this.openingDPD,
      this.currentDPD,
      this.lastEmiDate,
      required this.caseType,
      required this.riskRatingText,
      required this.riskRatingColor,
      required this.contactNumberEntity,
      required this.hasLinkedLoan,
      this.acceptanceAllocation,
      this.onTapCard,
      this.isFocusCustomer,
      this.isAllocatedToMyReportee = false,
      this.isGlobalSearch = false,
      this.is3BrokenPTP = false,
      this.currentAgeing,
      this.openAgeing,
      this.focusCustomerTag,
      this.isIndividual,
      this.nachStatus});

  final Function()? onTapCard;
  final bool? isGlobalSearch;
  final String accountName;
  final String? focusCustomerTag;
  final String loanAccountNumber;
  final String amount;
  final String? currentDemand;
  final String? lastEmiDate;
  final String dDate;
  final String? openingDPD;
  final String? currentDPD;
  final RiskType? riskType;
  final CaseType caseType;
  final bool ccReferred;
  final bool is3BrokenPTP;
  final String riskRatingText;
  final Color riskRatingColor;
  final bool? isAllocatedToMyReportee;
  final bool? acceptanceAllocation;
  final List<ContactNumberEntity> contactNumberEntity;
  final bool hasLinkedLoan;
  final String? openAgeing;
  final String? currentAgeing;
  final bool? isFocusCustomer;
  final String? penalCharges;
  final bool? isIndividual;
  final AccountDetailsAlertEntity? nachStatus;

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
                          color: (caseType == CaseType.bd ||
                                  caseType == CaseType.dl ||
                                  caseType == CaseType.npc)
                              ? context.getColor(AppColor.primary_red)
                              : context.getColor(AppColor.primary_dark_grey)),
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
                              caseType == CaseType.dl
                                  ? "${context.allocatedAccountLocalization.disposalLossAmountText} "
                                  : "${context.allocatedAccountLocalization.overdueDemandText} ",
                              amount.toString(),
                              isBold: true),
                          const SizedBox(height: Constants.kPadding4),
                          caseType == CaseType.dl || caseType == CaseType.bd
                              ? IgnorePointer()
                              : KeyValueWidget(
                                  "${context.allocatedAccountLocalization.currentDemandText} ",
                                  currentDemand.toString(),
                                  isBold: true),
                          const SizedBox(height: Constants.kPadding4),
                          penalCharges == null
                              ? IgnorePointer()
                              : KeyValueWidget(
                                  "${context.allocatedAccountLocalization.penalChargesText} ",
                                  penalCharges.toString(),
                                  isBold: true),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: Constants.kPadding8),
                  RiskTypeWidget(
                    color: riskRatingColor,
                    title: riskRatingText,
                    isCCReferred: ccReferred,
                    riskTypeEnum:
                        (caseType == CaseType.bd || caseType == CaseType.dl)
                            ? RiskType.none
                            : riskType ?? RiskType.none,
                  ),
                  const SizedBox(height: Constants.kPadding8),
                  Container(
                      padding:
                          const EdgeInsets.only(right: Constants.kPadding20),
                      child: const _DividerLineWidget()),
                  const SizedBox(height: Constants.kPadding8),
                  Container(
                    padding: const EdgeInsets.only(right: Constants.kPadding20),
                    child: caseType == CaseType.bd || caseType == CaseType.dl
                        ? _BottomBadDebtSection(
                            caseType: caseType,
                            dDate: dDate,
                            lastEmiDate: lastEmiDate)
                        : _BottomDueDateSection(
                            dDate: dDate,
                            currentAgeing: currentAgeing,
                            openAgeing: openAgeing,
                            openingDPD: openingDPD,
                            currentDPD: currentDPD),
                  ),
                  if (is3BrokenPTP) ...[
                    Padding(
                        padding: const EdgeInsets.only(
                            right: Constants.kPadding20,
                            top: Constants.kPadding8,
                            bottom: Constants.kPadding8),
                        child: const _DividerLineWidget()),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.warning,
                              color: AppColors.darkErrorRed,
                              size: Constants.kSize16,
                            ),
                            SizedBox(width: Constants.kPadding4),
                            Text(
                              context.allocatedAccountLocalization
                                  .threePlusBrokenPTPs,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium
                                  ?.copyWith(color: AppColors.darkErrorRed),
                            ),
                          ],
                        ),
                        Visibility(
                          visible: isFocusCustomer ?? false,
                          child: CustomBannerWdiegt(
                            text: focusCustomerTag ?? "",
                          ),
                        )
                      ],
                    ),
                  ],
                  if (!is3BrokenPTP && isFocusCustomer == true) ...[
                    Padding(
                        padding: const EdgeInsets.only(
                            right: Constants.kPadding20,
                            top: Constants.kPadding8,
                            bottom: Constants.kPadding8),
                        child: const _DividerLineWidget()),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CustomBannerWdiegt(
                          text: focusCustomerTag ?? "",
                        )
                      ],
                    )
                  ],
                  if ((isGlobalSearch ?? false) &&
                      nachStatus?.nachCurrentStatusTypes !=
                          NachCurrentStatusTypes.active) ...[
                    Padding(
                      padding: const EdgeInsets.only(
                        right: Constants.kPadding20,
                        top: Constants.kPadding10,
                      ),
                      child: CustomerCardAlertListItemWidget(
                        suffixIcon: FOSIcons.arrow_icon,
                        prefixIcon: FOSIcons.error_icon,
                        isEnable: true,
                        alertEntity: nachStatus,
                        onClickAlert: (alertType) {
                          collectionGlobalNavigatorKey.currentState?.push(
                              MaterialPageRoute(
                                  settings: RouteSettings(
                                      name: AppRouteNames
                                          .selectBankAccountScreen),
                                  builder: (context) {
                                    return SelectBankAccountScreen(
                                      installmentAmount:
                                          double.tryParse(amount) ?? 0,
                                      listContactNumber: contactNumberEntity,
                                      hpaNumber: loanAccountNumber,
                                      borrowerCoBorrowersMap: {
                                        NACHConstants.kBorrower: accountName
                                      },
                                      isIndividual: isIndividual ?? false,
                                    );
                                  }));
                        },
                      ),
                    )
                  ]
                ],
              ),
            ),
          ),
          CallWidget(
            contactNumberEntity: contactNumberEntity,
            hasLinkedLoan: hasLinkedLoan,
            hpaNumber: loanAccountNumber,
            isGlobalSearch: isGlobalSearch,
            acceptanceAllocation: acceptanceAllocation,
            onTap: isCallOptionEnable()
                ? () {
                    context.read<CloudTelephonyBloc>().add(
                        DecideOnlineCallEvent(
                            contactNumberEntity: contactNumberEntity,
                            hpaNumber: loanAccountNumber));
                  }
                : null,
          ),
        ],
      ),
    );
  }

  bool isCallOptionEnable() {
    if (contactNumberEntity.isEmpty) {
      return false;
    }
    // if (isGlobalSearch == true) {
    //   return isAllocatedToMyReportee ?? false;
    // }
    return true;
  }

  ShapeDecoration _getCardDecoration(BuildContext context) {
    var borderColor = ccReferred
        ? (caseType == CaseType.bd ||
                caseType == CaseType.dl ||
                caseType == CaseType.npc)
            ? context.getColor(AppColor.primary_red)
            : context.getColor(AppColor.primary_dark_grey)
        : (caseType == CaseType.bd ||
                caseType == CaseType.dl ||
                caseType == CaseType.npc)
            ? context.getColor(AppColor.primary_red)
            : Colors.transparent;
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
  final String? openAgeing;
  final String? currentAgeing;

  const _BottomDueDateSection(
      {required this.dDate,
      this.openingDPD,
      this.currentDPD,
      this.openAgeing,
      this.currentAgeing});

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
          fieldValue2: openAgeing,
        ),
        _KeyValueColumn(
          fieldKey: context.allocatedAccountLocalization.currentDPDText,
          fieldValue: currentDPD.toString(),
          fieldValue2: currentAgeing,
        ),
      ],
    );
  }
}

class _BottomBadDebtSection extends StatelessWidget {
  final CaseType caseType;
  final String dDate;
  final String? lastEmiDate;

  const _BottomBadDebtSection(
      {required this.caseType, required this.dDate, required this.lastEmiDate});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _KeyValueColumn(
            fieldKey: caseType == CaseType.bd
                ? context.allocatedAccountLocalization.bdDateText
                : context.allocatedAccountLocalization.dlDateText,
            fieldValue: dDate,
          ),
        ),
        Expanded(
          child: _KeyValueColumn(
            fieldKey: context.allocatedAccountLocalization.lastEmiDateText,
            fieldValue: lastEmiDate.toString(),
          ),
        ),
      ],
    );
  }
}
