import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/select_bank_account_entity.dart";
import "../../../nach_constants.dart";

class BankAccountWidget extends StatelessWidget {
  final SelectBankAccountEntity? selectBankAccountEntity;
  final String? selectedAccount;
  final Function(String value)? selectBankAccount;

  const BankAccountWidget(
      {super.key,
      this.selectBankAccountEntity,
      this.selectedAccount,
      this.selectBankAccount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Constants.kSize8),
      child: Card(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Constants.kSize10),
        ),
        color: context.getColor(AppColor.primary_white),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(
              // assign the color to the border color
              color: context.getColor(
                  selectBankAccountEntity?.accountNumber.toString() ==
                          selectedAccount
                      ? AppColor.secondary_blue
                      : AppColor.primary_white),
            ),
            borderRadius:
                BorderRadius.all(Radius.circular(Constants.kPadding10)),
          ),
          child: Stack(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: Constants.kSize8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Radio<String>(
                      fillColor: MaterialStateColor.resolveWith(
                          (states) => radioButtonColor()),
                      value:
                          selectBankAccountEntity?.accountNumber.toString() ??
                              "",
                      groupValue: selectedAccount ?? "",
                      onChanged: (value) {
                        selectBankAccount!(value!);
                      },
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: Constants.kSize8,
                            right: Constants.kSize16,
                            top: Constants.kSize16,
                            bottom: Constants.kSize16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        selectBankAccountEntity
                                                ?.accountHolderName ??
                                            "",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall!
                                            .copyWith(
                                                fontWeight: FontWeight.w600,
                                                color: _getAccountStatus()
                                                    ? AppColors
                                                        .primaryDisabledGrey
                                                    : AppColors.primaryBlack),
                                        maxLines: 2,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: Constants.kSize2),
                                        child: Text(
                                          selectBankAccountEntity
                                                  ?.customerType ??
                                              "",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w400,
                                                  color: _getAccountStatus()
                                                      ? AppColors
                                                          .primaryDisabledGrey
                                                      : AppColors.primaryBlack),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (selectBankAccountEntity?.isRegistered ==
                                    false)
                                  InkWell(
                                    child: Icon(
                                      FOSIcons.edit_icon,
                                      color: context
                                          .getColor(AppColor.secondary_blue),
                                      size: Constants.kSize20,
                                    ),
                                    onTap: () {},
                                  ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  top: Constants.kSize24,
                                  bottom: Constants.kSize12),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 5,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text.rich(
                                          TextSpan(
                                            children: <InlineSpan>[
                                              WidgetSpan(
                                                  child: Text(
                                                context
                                                    .allocatedAccountLocalization
                                                    .bankName,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium
                                                    ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: _getAccountStatus()
                                                            ? AppColors
                                                                .primaryDisabledGrey
                                                            : AppColors
                                                                .primaryBlack),
                                              )),
                                              WidgetSpan(
                                                child: Text(
                                                  "*",
                                                  style: TextStyle(
                                                      color: context.getColor(
                                                          AppColor
                                                              .primary_red)),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              top: Constants.kSize2),
                                          child: Text(
                                            selectBankAccountEntity?.bankName ??
                                                "",
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall!
                                                .copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    color: _getAccountStatus()
                                                        ? AppColors
                                                            .primaryDisabledGrey
                                                        : AppColors
                                                            .primaryBlack),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    flex: 5,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text.rich(
                                          TextSpan(
                                            children: <InlineSpan>[
                                              WidgetSpan(
                                                  child: Text(
                                                context
                                                    .allocatedAccountLocalization
                                                    .accountNumber,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium
                                                    ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        color: _getAccountStatus()
                                                            ? AppColors
                                                                .primaryDisabledGrey
                                                            : AppColors
                                                                .primaryBlack),
                                              )),
                                              WidgetSpan(
                                                child: Text(
                                                  "*",
                                                  style: TextStyle(
                                                      color: context.getColor(
                                                          AppColor
                                                              .primary_red)),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              top: Constants.kSize2),
                                          child: Text(
                                            selectBankAccountEntity
                                                    ?.accountNumber
                                                    .toString() ??
                                                "",
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall!
                                                .copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    color: _getAccountStatus()
                                                        ? AppColors
                                                            .primaryDisabledGrey
                                                        : AppColors
                                                            .primaryBlack),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (_getAccountStatus())
                Positioned(
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                        color: context.getColor(AppColor.primary_light_grey2),
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(Constants.kSize8),
                          topLeft: Radius.circular(Constants.kSize4),
                          bottomLeft: Radius.circular(Constants.kSize4),
                        )),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: Constants.kSize10,
                          vertical: Constants.kSize4),
                      child: Text(
                        context.allocatedAccountLocalization.inactive,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Color radioButtonColor() {
    if (_getAccountStatus()) {
      return AppColors.primaryDisabledGrey;
    } else if (selectBankAccountEntity?.accountNumber.toString() ==
        selectedAccount) {
      return AppColors.secondaryBlue;
    } else {
      return AppColors.primaryGrey;
    }
  }

  bool _getAccountStatus() {
    return (selectBankAccountEntity?.accountStatus.isNotEmpty ?? false) &&
        selectBankAccountEntity?.accountStatus == NACHConstants.kInActive;
  }
}
