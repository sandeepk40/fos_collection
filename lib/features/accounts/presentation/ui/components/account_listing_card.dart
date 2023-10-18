import 'package:dls/assets/constants.dart';
import 'package:dls/assets/f_o_s_icons_icons.dart';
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
    this.circularBorder = size10,
    this.onActionTap,
    this.padding =
        const EdgeInsets.symmetric(horizontal: size12, vertical: size12),
    this.margin =
        const EdgeInsets.symmetric(horizontal: size20, vertical: size10),
  });

  @override
  Widget build(BuildContext context) {
    if (accountListingEntity.ccReffered == true) {
      padding = const EdgeInsets.only(
          top: size24, left: size12, right: size12, bottom: size12);
      positionedDistance = size28;
    }
    return _plainCard(context);
  }

  Widget _plainCard(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: padding,
          margin: margin,
          decoration: _getCardDecoration(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                accountListingEntity.accountName,
                style: textStyleRegularW600(
                    (accountListingEntity.caseType == CaseType.bd ||
                            accountListingEntity.caseType == CaseType.dl
                        ? kRedColor
                        : kPrimaryColor),
                    size12),
              ),
              const SizedBox(height: size2),
              KeyValueWidget('$hpa ', accountListingEntity.loanAccountNumber),
              const SizedBox(height: size12),
              Row(
                children: [
                  Expanded(
                    flex: 7,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        accountListingEntity.caseType == CaseType.dl
                            ? KeyValueWidget('$disposalLossAmount ',
                                accountListingEntity.amount.toString(),
                                isBold: true)
                            : KeyValueWidget('$overdueDemand ',
                                accountListingEntity.amount.toString(),
                                isBold: true),
                        const SizedBox(height: size2),
                        accountListingEntity.caseType == CaseType.dl ||
                                accountListingEntity.caseType == CaseType.bd
                            ? const SizedBox()
                            : KeyValueWidget('$currentDemand ',
                                accountListingEntity.currentDemand.toString(),
                                isBold: true),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: accountListingEntity.riskType == RiskTypeEnum.none
                        ? const SizedBox()
                        : RiskTypeWidget(
                            color: accountListingEntity.riskRatingColor ??
                                kRedColor,
                            title: accountListingEntity.riskRatingText ?? '',
                            alignment: Alignment.centerLeft,
                          ),
                  ),
                ],
              ),
              const SizedBox(height: size12),
              _dividerLine(),
              const SizedBox(height: size12),
              accountListingEntity.caseType == CaseType.bd ||
                      accountListingEntity.caseType == CaseType.dl
                  ? _getBottomBadDebtSection()
                  : _getBottomDueDateSection(),
            ],
          ),
        ),
        Positioned(
          right: size24,
          top: positionedDistance,
          child: RawMaterialButton(
            shape: CircleBorder(),
            fillColor: context.getColor(AppColor.primary_white),
            constraints: BoxConstraints.tightFor(
              width: Constants.kSize36,
              height: Constants.kSize36,
            ),
            child: Icon(
              FOSIcons.phone_icon,
              color: context.getColor(AppColor.secondary_blue),
              size: Constants.kSize18,
            ),
            onPressed: () {},
          ),
        ),
        // positionedWidget ?? Container(),
        (accountListingEntity.ccReffered == true) ? _ccReference() : Container()
      ],
    );
  }

  ShapeDecoration _getCardDecoration() {
    Color borderColor = kTransparentColor;
    if (accountListingEntity.ccReffered == true) {
      if (accountListingEntity.caseType == CaseType.bd ||
          accountListingEntity.caseType == CaseType.dl) {
        borderColor = kRedBorderColor;
      } else {
        borderColor = kBlackBorderColor;
      }
    } else if (accountListingEntity.caseType == CaseType.bd ||
        accountListingEntity.caseType == CaseType.dl) {
      borderColor = kRedBorderColor;
    }

    return ShapeDecoration(
      color: Colors.white,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(circularBorder),
          side: BorderSide(color: borderColor)),
      shadows: const [
        BoxShadow(
          color: kShadowColor,
          blurRadius: 10,
          offset: Offset(0, 5),
          spreadRadius: 0,
        )
      ],
    );
  }

  Widget _keyValueColumn(String key, String value) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          key,
          style: textStyleRegularW400(kTextColorPrimary, size12),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: textStyleRegularW700(kTextColorPrimary, size12),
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

  Widget _getBottomDueDateSection() {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _keyValueColumn(dueDate, accountListingEntity.dDate),
        _keyValueColumn(openingDPD, accountListingEntity.openingDPD.toString()),
        _keyValueColumn(currentDPD, accountListingEntity.currentDPD.toString()),
      ],
    );
  }

  Widget _getBottomBadDebtSection() {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _keyValueColumn(
            accountListingEntity.caseType == CaseType.bd ? badDebtDate : dlDate,
            accountListingEntity.dDate),
        _keyValueColumn(
            lastEmiDate, accountListingEntity.openingDPD.toString()),
        _keyValueColumn('', ''),
      ],
    );
  }
}
