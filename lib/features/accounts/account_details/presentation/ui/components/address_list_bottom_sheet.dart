import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../../../../../core/components/custom_button.dart";
import "../../../../../../core/components/custom_radio_button.dart";
import "../../../../../../core/constants/app_colors.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/contact_address_entity.dart";

class AddressListBottomSheet extends StatelessWidget {
  AddressListBottomSheet(
      {super.key,
      this.contactAddressListEntity,
      this.onNavigateButtonTap,
      this.selectedContactAddress = "",
      this.isEnable,
      this.isShowLinkedLoan = false});

  final List<ContactAddressEntity>? contactAddressListEntity;
  final Function(String? selectedAddress)? onNavigateButtonTap;
  // TODO: Refactor class variable
  String? selectedContactAddress;
  final bool? isEnable;
  final bool isShowLinkedLoan;

  @override
  Widget build(BuildContext context) {
    if (contactAddressListEntity?.length == 1) {
      return Wrap(
        children: [
          GetTitleWidget(),
          AddressListWidget(
              isEnable: isEnable,
              contactAddressListEntity: contactAddressListEntity,
              selectContactFromList: (selectedContact) {
                selectedContactAddress = selectedContact;
              },
              isShowLinkedLoan: isShowLinkedLoan),
          NavigateButtonWidget(
            onNavigateButtonTap: () {
              if (selectedContactAddress?.isNotEmpty ?? false) {
                onNavigateButtonTap!(selectedContactAddress);
              }
            },
            isEnable: isEnable,
          )
        ],
      );
    } else if ((contactAddressListEntity?.length ?? 0) > 1) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GetTitleWidget(),
          Expanded(
              child: AddressListWidget(
                  isEnable: isEnable,
                  contactAddressListEntity: contactAddressListEntity,
                  selectContactFromList: (selectedContact) {
                    selectedContactAddress = selectedContact;
                  },
                  isShowLinkedLoan: isShowLinkedLoan)),
          NavigateButtonWidget(
            onNavigateButtonTap: () {
              if (selectedContactAddress?.isNotEmpty ?? false) {
                onNavigateButtonTap!(selectedContactAddress);
              }
            },
            isEnable: isEnable,
          )
        ],
      );
    } else {
      return Column(
        children: [
          GetTitleWidget(),
          Expanded(
              child: Center(
                  child: Text(context
                      .allocatedAccountLocalization.noaddressforBorrower))),
        ],
      );
    }
  }
}

class GetTitleWidget extends StatelessWidget {
  const GetTitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kSize12),
      child: Row(
        children: [
          Text(
            context.allocatedAccountLocalization.selectAddress,
            style: TextStyle(
                color: context.getColor(AppColor.primary_black),
                fontWeight: FontWeight.w600,
                fontSize: Constants.kSize18),
          ),
          Spacer(),
          IconButton(
            icon: Icon(
              Icons.close,
              color: AppColors.primaryDarkGrey,
              size: Constants.kSize24,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}

class AddressListWidget extends StatelessWidget {
  AddressListWidget(
      {super.key,
      this.contactAddressListEntity,
      this.selectContactFromList,
      this.selectedcontactAddressNotifier,
      this.id = "",
      this.isEnable,
      this.isShowLinkedLoan = false});

  final List<ContactAddressEntity>? contactAddressListEntity;
  final Function(String? selectOneContact)? selectContactFromList;
  late ValueNotifier<String>? selectedcontactAddressNotifier;
  // TODO: Refactor class variable
  String? id;
  final bool? isEnable;
  final bool isShowLinkedLoan;

  @override
  Widget build(BuildContext context) {
    selectedcontactAddressNotifier = ValueNotifier<String>("");
    if (contactAddressListEntity != null) {
      return ValueListenableBuilder<String>(
          valueListenable: selectedcontactAddressNotifier!,
          builder: (context, value, child) {
            return ListView.builder(
                shrinkWrap: true,
                itemCount: contactAddressListEntity?.length,
                itemBuilder: (BuildContext context, int index) {
                  ContactAddressEntity entity =
                      contactAddressListEntity![index];
                  return IgnorePointer(
                    ignoring: !(isEnable ?? true),
                    child: Wrap(
                      children: [
                        CustomRadioButton(
                            isSubtitleVisible: entity.isAddressValid == false,
                            subTitleWidget: Padding(
                              padding: const EdgeInsets.only(
                                  top: Constants.kPadding12),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.warning,
                                    color: AppColors.darkErrorRed,
                                  ),
                                  Text(
                                    context.allocatedAccountLocalization
                                        .wrongContactAddress,
                                    style: TextStyle(
                                        color: AppColors.darkErrorRed,
                                        fontWeight: FontWeight.bold),
                                  )
                                ],
                              ),
                            ),
                            actualValue: entity.type ?? "",
                            label:
                                "${addressTypeLabel(context, entity.type)} ${(entity.addressIndex != null && entity.addressIndex != 0) ? entity.addressIndex : ""}",
                            captionText: "${entity.address()}",
                            fontSize: Constants.kSize18,
                            group: id ?? "",
                            radioColor: context.getColor((isEnable ?? true)
                                ? AppColor.primary_black
                                : AppColor.primary_disabled_grey),
                            textColor: context.getColor((isEnable ?? true)
                                ? AppColor.primary_black
                                : AppColor.primary_disabled_grey),
                            onPressed: () => {
                                  selectedcontactAddressNotifier?.value =
                                      entity.type ?? "",
                                  selectContactFromList!(entity.address()),
                                  id = entity.type ?? ""
                                },
                            isMainContact: !(entity.isMainContact ?? true),
                            showMainContract: isShowLinkedLoan),
                        const Padding(
                          padding: const EdgeInsets.all(Constants.kSize10),
                          child: Divider(
                            thickness: Constants.kSize1,
                            color: kLightGreyColor,
                          ),
                        ),
                      ],
                    ),
                  );
                });
          });
    }
    return IgnorePointer();
  }

  String addressTypeLabel(BuildContext context, String? type) {
    if (type?.toLowerCase() ==
        context.allocatedAccountLocalization.officeAddressTypeText
            .toLowerCase()) {
      return context.allocatedAccountLocalization.officeAddressLabelText;
    } else if (type?.toLowerCase() ==
        context.allocatedAccountLocalization.permanentAddressTypeText
            .toLowerCase()) {
      return context.allocatedAccountLocalization.permanentAddressLabelText;
    } else if (type?.toLowerCase() ==
        context.allocatedAccountLocalization.currentAddressTypeText
            .toLowerCase()) {
      return context.allocatedAccountLocalization.currentAddressLabelText;
    } else {
      return type.toString();
    }
  }
}

class NavigateButtonWidget extends StatelessWidget {
  NavigateButtonWidget(
      {super.key, this.onNavigateButtonTap, this.isEnable = true});

  final Function? onNavigateButtonTap;
  final bool? isEnable;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kSize16),
      child: SizedBox(
        width: double.infinity,
        child: CustomButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5.0),
          ),
          borderColor: kLightGreyColor,
          label: context.allocatedAccountLocalization.navigate,
          style: TextStyle(
              color: context.getColor((isEnable ?? false)
                  ? AppColor.primary_white
                  : AppColor.primary_background_light_grey)),
          backgroundColor: WidgetStateColor.resolveWith((states) =>
              context.getColor((isEnable ?? false)
                  ? AppColor.primary_red
                  : AppColor.primary_light_grey1)),
          onPressed: () {
            if (isEnable ?? false) {
              onNavigateButtonTap!();
            }
          },
        ),
      ),
    );
  }
}
