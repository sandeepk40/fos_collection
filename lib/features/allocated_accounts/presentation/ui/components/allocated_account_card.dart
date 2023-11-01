import 'package:dls/assets/constants.dart';
import 'package:dls/assets/f_o_s_icons_icons.dart';
import 'package:dls/colors/app_color.dart';
import 'package:dls/colors/app_theme_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';
import 'package:fos_collection/features/allocated_accounts/presentation/ui/components/risk_type_widget.dart';
import 'package:fos_collection/features/widgets/key_value_widget.dart';
import 'package:localization/localization.dart';

class AllocatedAccountCard extends StatelessWidget {
  const AllocatedAccountCard({
    super.key,
    required this.accountListingEntity,
    this.onRowTap,
    this.onTapCard,
  });

  final Function? onRowTap;
  final Function()? onTapCard;
  final AllocatedAccountEntity accountListingEntity;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapCard,
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.only(
                left: Constants.kPadding20,
                top: Constants.kPadding16,
                bottom: Constants.kPadding16,
                right: 0),
            margin: const EdgeInsets.symmetric(
                horizontal: Constants.kPadding20,
                vertical: Constants.kPadding10),
            decoration: _getCardDecoration(context),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  accountListingEntity.accountName,
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontSize: 14.0,
                      color: (accountListingEntity.caseType == CaseType.BD ||
                              accountListingEntity.caseType == CaseType.DL ||
                              accountListingEntity.caseType == CaseType.NPC)
                          ? context.getColor(AppColor.primary_red)
                          : context.getColor(AppColor.primary_dark_grey)),
                ),
                const SizedBox(height: Constants.kPadding4),
                KeyValueWidget('${AllocatedAccountsConstants.kHpa} ',
                    accountListingEntity.loanAccountNumber),
                const SizedBox(height: Constants.kPadding8),
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        KeyValueWidget(
                            accountListingEntity.caseType == CaseType.DL
                                ? '${AllocatedAccountsConstants.kDisposalLossAmount} '
                                : '${AllocatedAccountsConstants.kOverdueDemand} ',
                            accountListingEntity.amount.toString(),
                            isBold: true),
                        const SizedBox(height: Constants.kPadding4),
                        accountListingEntity.caseType == CaseType.DL ||
                                accountListingEntity.caseType == CaseType.BD
                            ? const SizedBox()
                            : KeyValueWidget(
                                '${AllocatedAccountsConstants.kCurrentDemand} ',
                                accountListingEntity.currentDemand.toString(),
                                isBold: true),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: Constants.kPadding8),
                RiskTypeWidget(
                  color: accountListingEntity.riskRatingColor ?? kRedColor,
                  title: accountListingEntity.riskRatingText ?? '',
                  isCCReferred: accountListingEntity.ccReferred ?? false,
                  riskTypeEnum: (accountListingEntity.caseType == CaseType.BD ||
                          accountListingEntity.caseType == CaseType.DL)
                      ? RiskType.none
                      : accountListingEntity.riskType ?? RiskType.none,
                ),
                const SizedBox(height: Constants.kPadding8),
                Container(
                    padding: const EdgeInsets.only(right: Constants.kPadding20),
                    child: const _DividerLineWidget()),
                const SizedBox(height: Constants.kPadding8),
                Container(
                  padding: const EdgeInsets.only(right: Constants.kPadding20),
                  child: accountListingEntity.caseType == CaseType.BD ||
                          accountListingEntity.caseType == CaseType.DL
                      ? _BottomBadDebtSection(
                          accountListingEntity: accountListingEntity)
                      : _BottomDueDateSection(
                          accountListingEntity: accountListingEntity),
                )
              ],
            ),
          ),
          Positioned(
            right: Constants.kPadding30,
            top: Constants.kPadding16,
            child: RawMaterialButton(
                shape: const CircleBorder(),
                fillColor: context.getColor(AppColor.primary_white),
                constraints: const BoxConstraints.tightFor(
                  width: Constants.kSize36,
                  height: Constants.kSize36,
                ),
                child: Icon(
                  FOSIcons.phone_icon,
                  color: context.getColor(AppColor.secondary_blue),
                  size: Constants.kSize18,
                ),
                onPressed: () => onRowTap!(accountListingEntity)),
          ),
        ],
      ),
    );
  }

  ShapeDecoration _getCardDecoration(BuildContext context) {
    Color borderColor = kTransparentColor;
    if (accountListingEntity.ccReferred == true) {
      if (accountListingEntity.caseType == CaseType.BD ||
          accountListingEntity.caseType == CaseType.DL ||
          accountListingEntity.caseType == CaseType.NPC) {
        borderColor = context.getColor(AppColor.primary_red);
      } else {
        borderColor = context.getColor(AppColor.primary_dark_grey);
      }
    } else if (accountListingEntity.caseType == CaseType.BD ||
        accountListingEntity.caseType == CaseType.DL ||
        accountListingEntity.caseType == CaseType.NPC) {
      borderColor = context.getColor(AppColor.primary_red);
    }

    return ShapeDecoration(
      color: Colors.white,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            Constants.kBorderRadius10,
          ),
          side: BorderSide(color: borderColor)),
      shadows: const [
        BoxShadow(
          color: kShadowColor,
          blurRadius: Constants.kBorderRadius10,
          //offset: Offset(0, 5),
          spreadRadius: 0,
        )
      ],
    );
  }
}

class _DividerLineWidget extends StatelessWidget {
  const _DividerLineWidget(
      {super.key, this.lineColor = kDividerColor, this.dividerHeight = 1});

  final Color lineColor;
  final double dividerHeight;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: dividerHeight,
      color: lineColor,
    );
  }
}

class _KeyValueColumn extends StatelessWidget {
  const _KeyValueColumn({required this.fieldKey, required this.fieldValue});

  final String fieldValue;
  final String fieldKey;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          fieldKey,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: Constants.kSize5),
        Text(
          fieldValue,
          style: Theme.of(context)
              .textTheme
              .displayMedium
              ?.copyWith(fontSize: Constants.kSize12),
        ),
      ],
    );
  }
}

class _BottomDueDateSection extends StatelessWidget {
  const _BottomDueDateSection({super.key, required this.accountListingEntity});

  final AllocatedAccountEntity accountListingEntity;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _KeyValueColumn(
            fieldKey: AllocatedAccountsConstants.kDueDate,
            fieldValue: accountListingEntity.dDate),
        _KeyValueColumn(
            fieldKey: AllocatedAccountsConstants.kOpeningDPD,
            fieldValue: accountListingEntity.openingDPD.toString()),
        _KeyValueColumn(
            fieldKey: AllocatedAccountsConstants.kCurrentDPD,
            fieldValue: accountListingEntity.currentDPD.toString()),
      ],
    );
  }
}

class _BottomBadDebtSection extends StatelessWidget {
  const _BottomBadDebtSection({super.key, required this.accountListingEntity});

  final AllocatedAccountEntity accountListingEntity;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _KeyValueColumn(
            fieldKey: accountListingEntity.caseType == CaseType.BD
                ? AllocatedAccountsConstants.kBadDebtDate
                : AllocatedAccountsConstants.kDlDate,
            fieldValue: accountListingEntity.dDate),
        _KeyValueColumn(
            fieldKey: AllocatedAccountsConstants.kLastEmiDate,
            fieldValue: accountListingEntity.lastEmiDate.toString()),
        const _KeyValueColumn(
            fieldKey: '',
            fieldValue: ''), //TODO - Gurvinder/Bala - Why do you need it
      ],
    );
  }
}
