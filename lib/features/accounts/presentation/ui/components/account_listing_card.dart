import 'package:dls/assets/constants.dart';
import 'package:dls/colors/app_color.dart';
import 'package:dls/colors/app_theme_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fos_collection/core/constants/app_assets.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/core/constants/app_sizes.dart';
import 'package:fos_collection/core/constants/app_strings.dart';
import 'package:fos_collection/core/styles/app_styles.dart';
import 'package:fos_collection/features/accounts/domain/entities/account_listing_entity.dart';
import 'package:fos_collection/features/accounts/presentation/ui/components/risk_type_widget.dart';
import 'package:fos_collection/features/widgets/key_value_widget.dart';

class AccountListingCard extends StatelessWidget {
  final Function()? onActionTap;
  late EdgeInsets? padding;
  final EdgeInsets margin;
  final double circularBorder;
  AccountListingEntity accountListingEntity;
  double positionedDistance = size12;

  AccountListingCard({
    super.key,
    required this.accountListingEntity,
    this.circularBorder = Constants.kBorderRadius10,
    this.onActionTap,
    this.padding = const EdgeInsets.symmetric(
        horizontal: Constants.kPadding20, vertical: Constants.kPadding16),
    this.margin = const EdgeInsets.symmetric(
        horizontal: Constants.kPadding20, vertical: Constants.kPadding10),
  });

  @override
  Widget build(BuildContext context) {
    return _plainCard(context);
  }

  Widget _plainCard(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: padding,
          margin: margin,
          decoration: _getCardDecoration(context),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                accountListingEntity.accountName,
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: (accountListingEntity.caseType == CaseType.bd ||
                            accountListingEntity.caseType == CaseType.dl)
                        ? context.getColor(AppColor.primary_red)
                        : context.getColor(AppColor.primary_dark_grey)),
              ),
              const SizedBox(height: Constants.kPadding4),
              KeyValueWidget('$kHpa ', accountListingEntity.loanAccountNumber),
              const SizedBox(height: Constants.kPadding8),
              Row(
                children: [
                  Expanded(
                    flex: 7,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        accountListingEntity.caseType == CaseType.dl
                            ? KeyValueWidget('$kDisposalLossAmount ',
                                accountListingEntity.amount.toString(),
                                isBold: true)
                            : KeyValueWidget('$kOverdueDemand ',
                                accountListingEntity.amount.toString(),
                                isBold: true),
                        const SizedBox(height: Constants.kPadding4),
                        accountListingEntity.caseType == CaseType.dl ||
                                accountListingEntity.caseType == CaseType.bd
                            ? const SizedBox()
                            : KeyValueWidget('$kCurrentDemand ',
                                accountListingEntity.currentDemand.toString(),
                                isBold: true),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: Constants.kPadding8),
              accountListingEntity.riskType == RiskTypeEnum.none
                  ? const SizedBox()
                  : RiskTypeWidget(
                      color: accountListingEntity.riskRatingColor ?? kRedColor,
                      title: accountListingEntity.riskRatingText ?? '',
                      alignment: Alignment.centerLeft,
                    ),
              const SizedBox(height: Constants.kPadding8),
              _dividerLine(),
              const SizedBox(height: Constants.kPadding8),
              accountListingEntity.caseType == CaseType.bd ||
                      accountListingEntity.caseType == CaseType.dl
                  ? _getBottomBadDebtSection(context)
                  : _getBottomDueDateSection(context),
            ],
          ),
        ),
        Positioned(
          right: Constants.kPadding20,
          top: Constants.kPadding16,
          child: GestureDetector(
            onTap: onActionTap ?? () {},
            child: Container(
              decoration: const ShapeDecoration(
                shape: CircleBorder(side: BorderSide.none),
                shadows: [
                  BoxShadow(
                      color: Color(0x10000000),
                      blurRadius: Constants.kSize2,
                      offset: Offset.zero,
                      spreadRadius: -6)
                ],
              ),
              child: SvgPicture.asset(
                kCallButtonImage,
              ),
            ),
          ),
        ),
        // positionedWidget ?? Container(),
        //(accountListingEntity.ccReffered == true) ? _ccReference() : Container()
      ],
    );
  }

  ShapeDecoration _getCardDecoration(BuildContext context) {
    Color borderColor = kTransparentColor;
    if (accountListingEntity.ccReffered == true) {
      if (accountListingEntity.caseType == CaseType.bd ||
          accountListingEntity.caseType == CaseType.dl) {
        borderColor = context.getColor(AppColor.primary_red);
      } else {
        borderColor = context.getColor(AppColor.primary_dark_grey);
      }
    } else if (accountListingEntity.caseType == CaseType.bd ||
        accountListingEntity.caseType == CaseType.dl) {
      borderColor = context.getColor(AppColor.primary_red);
    }

    return ShapeDecoration(
      color: Colors.white,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(circularBorder),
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

  Widget _keyValueColumn(String key, String value, BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          key,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: Constants.kSize5),
        Text(
          value,
          style:
              Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 12),
        ),
      ],
    );
  }

  Widget _dividerLine({Color color = kDividerColor}) {
    return Container(
      width: double.infinity,
      height: 1,
      color: color,
    );
  }

  Widget _ccReference() {
    return Align(
      alignment: Alignment.topRight,
      child: Container(
        margin: margin,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: ShapeDecoration(
          color: kTextColorPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(circularBorder),
              bottomLeft: Radius.circular(circularBorder),
            ),
          ),
        ),
        child:
            Text(ccReffered, style: textStyleRegularW500(kWhiteColor, size12)),
      ),
    );
  }

  Widget _getBottomDueDateSection(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _keyValueColumn(kDueDate, accountListingEntity.dDate, context),
        _keyValueColumn(
            kOpeningDPD, accountListingEntity.openingDPD.toString(), context),
        _keyValueColumn(
            kCurrentDPD, accountListingEntity.currentDPD.toString(), context),
      ],
    );
  }

  Widget _getBottomBadDebtSection(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _keyValueColumn(
            accountListingEntity.caseType == CaseType.bd
                ? kBadDebtDate
                : kDlDate,
            accountListingEntity.dDate,
            context),
        _keyValueColumn(
            kLastEmiDate, accountListingEntity.openingDPD.toString(), context),
        _keyValueColumn('', '', context),
      ],
    );
  }
}
