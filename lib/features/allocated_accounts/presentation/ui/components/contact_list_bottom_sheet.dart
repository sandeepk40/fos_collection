import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../core/constants/app_colors.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../account_details/domain/entities/contact_number_entity.dart";
import "../../../../account_details/presentation/ui/components/custom_button.dart";
import "../../../../account_details/presentation/ui/components/custom_radio_button.dart";

class ContactListBottomSheet extends StatelessWidget {
  ContactListBottomSheet(
      {super.key,
      this.contactNumberListEntity,
      this.onCallButtonTap,
      this.selectedContactNumberNotifier,
      this.selectedContactNumber = "",
      this.selectedContactNumberType = ""});

  final List<ContactNumberEntity>? contactNumberListEntity;
  final Function(String? selectContact)? onCallButtonTap;
  late ValueNotifier<String>? selectedContactNumberNotifier;
  String? selectedContactNumberType;
  String? selectedContactNumber;
  @override
  Widget build(BuildContext context) {
    selectedContactNumberNotifier = ValueNotifier<String>("");
    return ValueListenableBuilder<String>(
        valueListenable: selectedContactNumberNotifier!,
        builder: (context, value, child) {
          return Column(
            children: [
              Padding(
                  padding: EdgeInsets.fromLTRB(Constants.kSize10,
                      Constants.kSize24, Constants.kSize10, Constants.kSize24),
                  child: Text(
                    kSelectAContact,
                    style: TextStyle(
                        color: context.getColor(AppColor.primary_black),
                        fontWeight: FontWeight.w600,
                        fontSize: Constants.kSize18),
                  )),
              Expanded(
                child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: contactNumberListEntity?.length,
                    itemBuilder: (BuildContext context, int index) {
                      ContactNumberEntity entity =
                          contactNumberListEntity![index];
                      return Wrap(
                        children: [
                          CustomRadioButton(
                            actualValue: entity.type,
                            label: entity.type == kPrimaryNumber
                                ? "$kPrimaryContact\n\n${entity.phoneNumber}"
                                : "$kAlternateContact\n\n${entity.phoneNumber}",
                            fontSize: Constants.kSize18,
                            group: selectedContactNumberType,
                            radioColor:
                                context.getColor(AppColor.primary_black),
                            textColor: context.getColor(AppColor.primary_black),
                            onPressed: () => {
                              selectedContactNumberNotifier?.value =
                                  entity.type!,
                              selectedContactNumberType = entity.type,
                              selectedContactNumber = entity.phoneNumber!
                            },
                          ),
                          Visibility(
                              visible: entity.isContactNumberValid == true,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.warning,
                                    color: AppColors.darkErrorRed,
                                  ),
                                  Text(
                                    kWrongContactNumber,
                                    style: TextStyle(
                                        color: AppColors.darkErrorRed,
                                        fontWeight: FontWeight.bold),
                                  )
                                ],
                              )),
                          const Padding(
                            padding: const EdgeInsets.all(Constants.kSize10),
                            child: Divider(
                              thickness: Constants.kSize1,
                              color: kLightGreyColor,
                            ),
                          ),
                        ],
                      );
                    }),
              ),
              Padding(
                padding: const EdgeInsets.all(Constants.kSize10),
                child: SizedBox(
                  width: double.infinity,
                  child: CustomButton(
                    borderColor: kLightGreyColor,
                    label: kCallNow,
                    style: TextStyle(
                        color: context.getColor(AppColor.primary_white)),
                    backgroundColor: MaterialStateColor.resolveWith(
                        (states) => context.getColor(AppColor.primary_black)),
                    onPressed: () {
                      if (selectedContactNumber?.isNotEmpty == true) {
                        onCallButtonTap!(selectedContactNumber);
                        Navigator.pop(context);
                      }
                    },
                  ),
                ),
              ),
            ],
          );
        });
  }
}
