import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/entity/contact_number_entity.dart";
import "../../../accounts/allocated_accounts/presentation/bloc/allocated_accounts_bloc.dart";
import "../bloc/cloud_telephony_bloc.dart";

class CallWidget extends StatelessWidget {
  const CallWidget({
    super.key,
    required this.contactNumberEntity,
    required this.hpaNumber,
    required this.onTap,
    this.hasLinkedLoan,
    this.isGlobalSearch,
    this.isCircleCallButton = true,
    this.isPositionRequired = true,
    this.acceptanceAllocation,
  });
  final List<ContactNumberEntity> contactNumberEntity;
  final String hpaNumber;
  final bool isCircleCallButton;
  final bool isPositionRequired;
  final bool? hasLinkedLoan;
  final void Function()? onTap;
  final bool? isGlobalSearch;
  final bool? acceptanceAllocation;

  bool isContactNumberAvailable() {
    if (contactNumberEntity.isEmpty) {
      return false;
    }
    return contactNumberEntity.first.phoneNumber?.isNotEmpty ?? false;
  }

  bool isCircularCallColorButtonEnable() {
    if (onTap == null) {
      return false;
    }
    return isContactNumberAvailable();
  }

  @override
  Widget build(BuildContext context) {
    return isCircleCallButton
        ? isPositionRequired
            ? Positioned(
                right: Constants.kPadding30,
                top: Constants.kPadding16,
                child: Row(
                  children: [
                    hasLinkedLoan == true &&
                            isGlobalSearch != true &&
                            acceptanceAllocation == true
                        ? _getCircularLinkeLoanButtonWidget(context)
                        : SizedBox(),
                    _getCircularCallButtonWidget(context),
                  ],
                ),
              )
            : _getCircularCallButtonWidget(context)
        : InkWell(
            key: ValueKey("CustomerDetails_Call_Action"),
            onTap: isContactNumberAvailable() ? onTap : null,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(
                  FOSIcons.phone_icon,
                  color: isContactNumberAvailable()
                      ? context.getColor(AppColor.primary_shadow_black)
                      : context.getColor(AppColor.primary_disabled_grey),
                  size: Constants.kSize16,
                ),
                const SizedBox(
                  height: Constants.kSize8,
                ),
                Padding(
                  padding: const EdgeInsets.all(Constants.kSize8),
                  child: Text(
                    kCall,
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ), // <-- Text
              ],
            ),
          );
  }

  Widget _getCircularCallButtonWidget(BuildContext context) {
    return RawMaterialButton(
      shape: const CircleBorder(),
      fillColor: context.getColor(AppColor.primary_white),
      constraints: const BoxConstraints.tightFor(
        width: Constants.kSize36,
        height: Constants.kSize36,
      ),
      onPressed: isCircularCallColorButtonEnable()
          ? () {
              context.read<CloudTelephonyBloc>().add(DecideOnlineCallEvent(
                  contactNumberEntity: contactNumberEntity,
                  hpaNumber: hpaNumber));
            }
          : null,
      child: Icon(
        FOSIcons.phone_icon,
        color: isCircularCallColorButtonEnable()
            ? context.getColor(AppColor.secondary_blue)
            : context.getColor(AppColor.primary_disabled_grey),
        size: Constants.kSize18,
      ),
    );
  }

  Widget _getCircularLinkeLoanButtonWidget(BuildContext context) {
    return RawMaterialButton(
      shape: const CircleBorder(),
      fillColor: context.getColor(AppColor.primary_white),
      constraints: const BoxConstraints.tightFor(
        width: Constants.kSize36,
        height: Constants.kSize36,
      ),
      onPressed: hasLinkedLoan ?? false
          ? () {
              context
                  .read<AllocatedAccountsBloc>()
                  .add(OnLinkedLoanTapEvent(hpa: hpaNumber));
            }
          : null,
      child: Icon(
        FOSIcons.link,
        color: hasLinkedLoan ?? false
            ? context.getColor(AppColor.secondary_blue)
            : context.getColor(AppColor.primary_disabled_grey),
        size: Constants.kSize18,
      ),
    );
  }
}
