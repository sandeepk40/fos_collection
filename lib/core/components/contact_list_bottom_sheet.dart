import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../core/constants/app_colors.dart";
import "../../../../../core/constants/app_strings.dart";

import "../entity/contact_number_entity.dart";
import "../extensions/collection_localization_extension.dart";
import "custom_button.dart";
import "custom_radio_button.dart";

class ContactListBottomSheet extends StatelessWidget {
  ContactListBottomSheet(
      {super.key,
      this.contactNumberListEntity,
      this.onCallButtonTap,
      this.selectedContactNumber = ""});

  final List<ContactNumberEntity>? contactNumberListEntity;
  final Function(String? selectContact)? onCallButtonTap;

  // TODO: Refactor class variable
  String? selectedContactNumber;
  @override
  Widget build(BuildContext context) {
    if (contactNumberListEntity?.length == 1) {
      return Wrap(
        children: [
          GetTitleWidget(),
          GetContactListWidget(
              contactNumberListEntity: contactNumberListEntity,
              selectContactFromList: (selectedContact) {
                selectedContactNumber = selectedContact;
              }),
          GetCallNowButtonWidget(onCallButtonTap: () {
            if (selectedContactNumber?.isNotEmpty ?? false) {
              onCallButtonTap!(selectedContactNumber);
              Navigator.pop(context);
            }
          })
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GetTitleWidget(),
          Expanded(
              child: GetContactListWidget(
                  contactNumberListEntity: contactNumberListEntity,
                  selectContactFromList: (selectedContact) {
                    selectedContactNumber = selectedContact;
                  })),
          GetCallNowButtonWidget(onCallButtonTap: () {
            if (selectedContactNumber?.isNotEmpty ?? false) {
              onCallButtonTap!(selectedContactNumber);
              Navigator.pop(context);
            }
          })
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
        padding: EdgeInsets.fromLTRB(Constants.kSize10, Constants.kSize24,
            Constants.kSize10, Constants.kSize24),
        child: Text(
          context.collectionCommonLocalization.selectAContactText,
          style: TextStyle(
              color: context.getColor(AppColor.primary_black),
              fontWeight: FontWeight.w600,
              fontSize: Constants.kSize18),
        ));
  }
}

class GetContactListWidget extends StatelessWidget {
  GetContactListWidget(
      {super.key,
      this.contactNumberListEntity,
      this.selectContactFromList,
      this.selectedContactNumberNotifier,
      this.id = ""});

  final List<ContactNumberEntity>? contactNumberListEntity;
  final Function(String? selectOneContact)? selectContactFromList;
  late ValueNotifier<String>? selectedContactNumberNotifier;
  // TODO: Refactor class variable
  String? id;

  @override
  Widget build(BuildContext context) {
    selectedContactNumberNotifier = ValueNotifier<String>("");
    return ValueListenableBuilder<String>(
        valueListenable: selectedContactNumberNotifier!,
        builder: (context, value, child) {
          return ListView.builder(
              shrinkWrap: true,
              itemCount: contactNumberListEntity?.length,
              itemBuilder: (BuildContext context, int index) {
                ContactNumberEntity entity = contactNumberListEntity![index];
                return Wrap(
                  children: [
                    CustomRadioButton(
                      isSubtitleVisible: entity.isInvalidContactNumber == true,
                      subTitleWidget: Padding(
                        padding:
                            const EdgeInsets.only(top: Constants.kPadding12),
                        child: Row(
                          children: [
                            Icon(
                              Icons.warning,
                              color: AppColors.darkErrorRed,
                            ),
                            Text(
                              context.allocatedAccountLocalization
                                  .wrongContactNumberText,
                              style: TextStyle(
                                  color: AppColors.darkErrorRed,
                                  fontWeight: FontWeight.bold),
                            )
                          ],
                        ),
                      ),
                      actualValue: entity.id?.toString() ?? "",
                      label: entity.type == kPrimaryNumber
                          ? "${context.allocatedAccountLocalization.primaryContactText}\n\n${entity.phoneNumber}"
                          : "${context.allocatedAccountLocalization.alternateContactText}\n\n${entity.phoneNumber}",
                      fontSize: Constants.kSize18,
                      group: id ?? "",
                      radioColor: context.getColor(AppColor.primary_black),
                      textColor: context.getColor(AppColor.primary_black),
                      onPressed: () => {
                        selectedContactNumberNotifier?.value =
                            entity.id?.toString() ?? "",
                        selectContactFromList!(entity.phoneNumber!),
                        id = entity.id?.toString() ?? ""
                      },
                    ),
                    const Padding(
                      padding: const EdgeInsets.all(Constants.kSize10),
                      child: Divider(
                        thickness: Constants.kSize1,
                        color: kLightGreyColor,
                      ),
                    ),
                  ],
                );
              });
        });
  }
}

class GetCallNowButtonWidget extends StatelessWidget {
  GetCallNowButtonWidget({super.key, this.onCallButtonTap});

  final Function? onCallButtonTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kSize10),
      child: SizedBox(
        width: double.infinity,
        child: CustomButton(
          borderColor: kLightGreyColor,
          label: context.allocatedAccountLocalization.callNowText,
          style: TextStyle(color: context.getColor(AppColor.primary_white)),
          backgroundColor: WidgetStateColor.resolveWith(
              (states) => context.getColor(AppColor.primary_black)),
          onPressed: () {
            onCallButtonTap!();
          },
        ),
      ),
    );
  }
}
