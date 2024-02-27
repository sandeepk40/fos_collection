import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class BankAccountWidget extends StatelessWidget {
  final String? accountHolderName;
  final String? customerType;
  final String? bankName;
  final String? accountNumber;
  final String? selectedAccount;
  final Function(String value)? selectBankAccount;

  const BankAccountWidget(
      {super.key,
      this.accountHolderName,
      this.customerType,
      this.bankName,
      this.accountNumber,
      this.selectedAccount,
      this.selectBankAccount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Constants.kSize8),
      child: Card(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Constants.kSize10),
        ),
        color: context.getColor(AppColor.primary_white),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(
              width: 1.0,
              // assign the color to the border color
              color: context.getColor(accountNumber == selectedAccount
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
                      fillColor: MaterialStateColor.resolveWith((states) =>
                          context.getColor(accountNumber == selectedAccount
                              ? AppColor.secondary_blue
                              : AppColor.primary_grey)),
                      value: accountNumber ?? "",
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
                            Text(
                              accountHolderName ?? "",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryBlack),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.only(top: Constants.kSize2),
                              child: Text(customerType ?? "",
                                  style: Theme.of(context).textTheme.bodySmall),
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
                                                "Bank name",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium,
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
                                            bankName ?? "",
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall!
                                                .copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    color:
                                                        AppColors.primaryBlack),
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
                                                "Account number",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium,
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
                                            accountNumber ?? "",
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall!
                                                .copyWith(
                                                    fontWeight: FontWeight.w600,
                                                    color:
                                                        AppColors.primaryBlack),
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
                      "Inactive",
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
}
